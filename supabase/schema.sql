CREATE TABLE IF NOT EXISTS public.experiment_responses (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  participant_type TEXT NOT NULL CHECK (participant_type IN ('ai', 'human')),
  participant_name TEXT NOT NULL,
  anchor_value INTEGER NOT NULL,
  anchor_condition TEXT NOT NULL CHECK (anchor_condition IN ('extreme_low', 'low', 'reasonable', 'high', 'extreme_high')),
  info_condition TEXT NOT NULL CHECK (info_condition IN ('none', 'cost_justified', 'strategic_bluff')),
  counter_offer INTEGER NOT NULL,
  target_price INTEGER NOT NULL,
  walkaway_price INTEGER NOT NULL,
  strategy TEXT DEFAULT '',
  reasoning TEXT DEFAULT ''
);

ALTER TABLE public.experiment_responses ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Allow all operations" ON public.experiment_responses;
CREATE POLICY "Allow all operations" ON public.experiment_responses
  FOR ALL TO anon, authenticated
  USING (true)
  WITH CHECK (true);

GRANT SELECT, INSERT, UPDATE, DELETE ON public.experiment_responses TO anon, authenticated;
