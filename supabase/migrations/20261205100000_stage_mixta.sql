-- «Mixta»: a stage with a track to follow and waypoints too, imported together from one GPX
alter table public.stages drop constraint if exists stages_kind_check;
alter table public.stages add constraint stages_kind_check check (kind in ('seg_track', 'seg_wp', 'caza', 'mixta'));
