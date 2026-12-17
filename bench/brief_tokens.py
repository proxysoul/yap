import subprocess as sp, tiktoken, json
e=tiktoken.get_encoding('o200k_base')
rows=[]
for sym in ['reply','buttons','bb','stepNo','draw','tick','px']:
    brief=sp.run(['./yap','games/hood/hood.yap','--brief',sym],capture_output=True,text=True).stdout
    uses=sp.run(['./yap','games/hood/hood.yap','--uses',sym],capture_output=True,text=True).stdout
    grep=sp.run('grep -n -w '+sym+' games/hood/*.yap',shell=True,capture_output=True,text=True).stdout
    rows.append({'symbol':sym,'brief':len(e.encode(brief)),'uses':len(e.encode(uses)),'grep':len(e.encode(grep)),'answer':brief.strip()})
src=sum(len(e.encode(open('games/hood/'+f).read())) for f in __import__('os').listdir('games/hood') if f.endswith('.yap'))
print(json.dumps({'project_tokens':src,'rows':rows},indent=1))
