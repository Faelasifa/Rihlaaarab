-- Run once in Supabase SQL Editor, on a new project.
create table public.profiles(id uuid primary key references auth.users on delete cascade,name text not null,role text not null default 'student' check(role in ('student','teacher')));
create table public.progress(user_id uuid primary key references public.profiles on delete cascade,state jsonb not null);
create table public.classes(id uuid primary key default gen_random_uuid(),teacher_id uuid not null references public.profiles on delete cascade,name text not null,code text unique not null);
create table public.members(class_id uuid references public.classes on delete cascade,student_id uuid references public.profiles on delete cascade,primary key(class_id,student_id));
create table public.attempts(id bigint generated always as identity primary key,student_id uuid not null references public.profiles on delete cascade,grade int check(grade between 1 and 12),unit text not null,correct int not null,total int not null,stars int check(stars between 0 and 3),created_at timestamptz default now(),check(total>0 and correct between 0 and total));
create function public.new_profile() returns trigger language plpgsql security definer set search_path='' as $$begin insert into public.profiles(id,name) values(new.id,left(coalesce(new.raw_user_meta_data->>'name','Siswa'),80));return new;end;$$;
create trigger rihla_new_user after insert on auth.users for each row execute function public.new_profile();
alter table public.profiles enable row level security;
alter table public.progress enable row level security;
alter table public.classes enable row level security;
alter table public.members enable row level security;
alter table public.attempts enable row level security;
create policy own_profile on public.profiles for select to authenticated using(id=auth.uid());
create policy own_progress on public.progress for all to authenticated using(user_id=auth.uid()) with check(user_id=auth.uid() and exists(select 1 from public.profiles where id=auth.uid() and role='student'));
create policy teacher_classes on public.classes for all to authenticated using(teacher_id=auth.uid()) with check(teacher_id=auth.uid() and exists(select 1 from public.profiles where id=auth.uid() and role='teacher'));
create policy own_attempt_read on public.attempts for select to authenticated using(student_id=auth.uid());
create policy own_attempt_insert on public.attempts for insert to authenticated with check(student_id=auth.uid() and exists(select 1 from public.profiles where id=auth.uid() and role='student'));
create function public.join_class(class_code text) returns void language plpgsql security definer set search_path='' as $$declare cid uuid;begin if not exists(select 1 from public.profiles where id=auth.uid() and role='student') then raise exception 'Hanya siswa';end if;select id into cid from public.classes where code=class_code;if cid is null then raise exception 'Kode kelas tidak ditemukan';end if;insert into public.members values(cid,auth.uid()) on conflict do nothing;end;$$;
create function public.class_report(target_class uuid) returns table(name text,attempts bigint,passed bigint,accuracy numeric) language plpgsql security definer set search_path='' as $$begin if not exists(select 1 from public.classes where id=target_class and teacher_id=auth.uid()) then raise exception 'Akses ditolak';end if;return query select p.name,count(a.id),count(a.id) filter(where a.stars>0),coalesce(round(100.0*sum(a.correct)/nullif(sum(a.total),0),1),0) from public.members m join public.profiles p on p.id=m.student_id left join public.attempts a on a.student_id=p.id where m.class_id=target_class group by p.id,p.name;end;$$;
revoke all on function public.join_class(text) from public,anon;
revoke all on function public.class_report(uuid) from public,anon;
grant execute on function public.join_class(text),public.class_report(uuid) to authenticated;
-- Promote a verified teacher manually (replace email):
-- update public.profiles set role='teacher' where id=(select id from auth.users where email='guru@example.com');
