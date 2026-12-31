Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740974;
	b=KNCHwTZuatNVzuKaD8gEk7o5djh5nbQhiobF+0eXYAhqc4OyHIzINbgpRDtDA3m8SkyB
	 TPUMPudeal5L3KxVj1Vy5qEU1rD13xcmBRT/VD2ucpgFzdL2ubikmfOLWagBRKCh8E2Rf
	 2pth53nx2hNaks9hpupTbz1h1wyIhFOtW88dOMyy4/Xvbw9rLGj5N3/goaY3/5xlLn2w5
	 waXKaidlFdhIA7pNbUnuBjLRLbmEuplJkuiPy+8Z8N2Jh3KIQjNJGQGGMv3DG0oEDkBII
	 5wiPySGzK5WBjdzAnNoZ6JRbeKWcRKpmpRtrOSEPqeeRFe28yJMH0dH7ZpaZrYwTRPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740974;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KDEAkU8o1bHb+OkND717bjLORwidvl3iQeBv3IlxnQQ=;
	b=0vvhEGfE1KSSnai6hS/7CLZh6Fs2INecy7X6mOHSAARJwfYxhV0tqf2IT5RFD+dhc3rS
	 vnGxvA4MKVzzgdgKkdpmCAdyaS/WlUi+vZFvpXW9xn7L4YenxzrO+8Kgl3KPKNxelZ5/q
	 DOU0xSLKbuHpreENjso7shUuXKX8+Rf+uzvzN4JrDHrxkx8nICF5VGDHss4hHS6ZnJefX
	 OZIJJBkkf4T4iF80m7bwLVBQj7ZfONYXl0EDEPowDaNT/PN6+gGh37nW7V4JVKH2XrlXZ
	 Geh2hgP+ZBsy39amPDg4dGklQV8uBRLF/XH6+Gx7Jfl3VduSswoG+HKk37N/texqatQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PA9U8WrT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609FD606A31F;
	Thu, 31 Dec 2026 18:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PA9U8WrT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B0C1F000CA;
	Thu, 31 Dec 2026 18:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798740974;
	bh=KDEAkU8o1bHb+OkND717bjLORwidvl3iQeBv3IlxnQQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PA9U8WrTDrLA5cdWUe3xiLW449kIGtRBikLKKrNu46CcsB2NmHyDaYxBzrJu6Lg4A
	 StlEEE4+XQqWoFIf4nEJDooQg0wU7SAYeuTK7VSFFfe1oc3RXGtPbnonpElXHiys+1
	 GeM9LBJyv6Bv1JHXTgb3W9zZzGih70NABGrXPuTC874EMZOkMKV3oJefU92s4zfV59
	 uUkQJS7nzpqX5PkC7jGWMIgwnWFrPvn4kPSUfqTrUyD+chDvAtfGb4UJX6BWdI8j3I
	 +Kg/eEvtgX3UC62yy2LyQH8WISyYPu75pBO8J/6/3pj/8BKCgQgAnmkcSqOhfwPNEk
	 ckirdHeAos1Nw==
Date: Thu, 31 Dec 2026 10:16:13 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Nima Shirzady <shirzady.1934@gmail.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, daniel@iogearbox.net, razor@blackwall.org,
 ast@kernel.org, netdev@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_mirred: orphan a prefetched
 socket before redirect
Message-ID: <20261231101613.577133dc@kernel.org>
In-Reply-To: <179858820929.3116484.14807210341904392001.git-patchwork-notify@kernel.org>
References: <20261219195947.111145-1-shirzady.1934@gmail.com>
	<179858820929.3116484.14807210341904392001.git-patchwork-notify@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 29 Dec 2026 23:50:09 +0000 patchwork-bot+netdevbpf@kernel.org
wrote:
> Here is the summary with links:
>   - [net,v2] net/sched: act_mirred: orphan a prefetched socket before redirect
>     https://git.kernel.org/netdev/net/c/47a06e426ed8

Dropping this since Nik is planning to address root cause
