-- The department the applicant would like to join. `not valid` enforces the
-- check on new rows only: applications sent before the field existed have none.
alter table public.applications
	add column department text,
	add constraint applications_department_check check (
		department is not null
		and department in (
			'software',
			'electronics',
			'mechanics',
			'design',
			'marketing',
			'logistics'
		)
	) not valid;
