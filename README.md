# MUNPilot

AI-powered Model United Nations preparation workspace. Every generation requires the delegate's own Gemini API key. No offline generators or shared AI key.

The complete source is stored in the split `munpilot-source.part-*` archive. Render runs `build.sh` to assemble the static site into `public/`.

To inspect the source locally:

```bash
cat munpilot-source.part-* | base64 -d > munpilot-source.zip
unzip -o munpilot-source.zip -d ./source
```

The source archive contains the application, database migration, setup guide and security notes. Supabase uses user-scoped Row Level Security. Gemini keys stay in each user's browser and are sent directly to Google.

No Gemini API key or Supabase service-role secret is committed here.