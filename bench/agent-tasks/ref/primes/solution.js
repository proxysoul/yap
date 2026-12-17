const n=+process.argv[2];let c=0;if(n>2){const s=new Uint8Array(n);for(let i=2;i<n;i++){if(s[i])continue;c++;for(let j=i*i;j<n;j+=i)s[j]=1}}console.log(c)
