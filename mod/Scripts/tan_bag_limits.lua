IF
LongRestFinished()
AND
DB_SDL_TanBag_Uses(_Count)
THEN
NOT DB_SDL_TanBag_Uses(_Count);
DB_SDL_TanBag_Uses(0);