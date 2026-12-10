Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875356;
	b=KofLB//Cdexg6E1clyCgUyPPdhDD6q7mHmYz5unIF+Yjbo4htUn1ngFQ9+LoEJHfdVxV
	 CoMwFxav/nu95De9/3WKjPTT0gQdMEIIkC6+vOBy0eniKkupqZQlRSqsscDvWRHKCMN5P
	 IPfGo+hsodoM+HLQ23PvntY9ZYMa3f2iBVHKTP+2x7cxTEMazsLBvvedTLvqsAUvjg4JR
	 n9zBfhBsXKQvNrhbL3hwYmZykY9tC2iIUqALJansjQmtY4GW4eqGR+JX3r9sjr2STXFhX
	 KMiFxaCbfdwXUJyyI0vPQ2Eukkg/KvcL8EXn/y0NfF88Eit6WkEM/yOEw+yyBZWeTew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=KjM5evJbyxImZ00IiB+uLTSfcKIT2Xjl5/JgdGjjxYs=;
	b=NLxVve3lwH6aBT+N91pm87nluh0q1nwrwMl/lInChR0ibEnFTTfy+3qFTRown3qP7CYO
	 VrGJajq9kOuogV5X/+eLkQLQI+w3LOcisXGm41ooMWpqil44VP9AfPvDn6I9oqs5UCaks
	 hZw2IUtcxjDkaWyO8eD6vgkW17aCYgAunwWNlb5oDyGkBHPDx5nS4LAuaAw2MSnFdbmai
	 hzdDPQ7suIzi3POyYNZ9FRuPkeylfcVz3xac6hqHH+mtWq7+G01KB+DUTlMJZ+D3ytb+P
	 lgCRqFi6HGrc1pwt00Jk31YYBGqGy5pwVCMsikzmzjuNSfMuHDcLpc8dGVb5cn1/8bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEDo8YQ+;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D322606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 04:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D322606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEDo8YQ+
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so106800a12.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 20:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875356; x=1797480156; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KjM5evJbyxImZ00IiB+uLTSfcKIT2Xjl5/JgdGjjxYs=;
        b=LEDo8YQ+axHoygrV0//sw/3tImxRyjWGV5GFw+p7K/W8bfuvP6hexHaDDB/8WI2j4Y
         YQ1EJjWgbejRPhIWI0djjJyOe9kyHJ4Y+iCNFkvBps/SE56DFFQo75axLm97fGaduJi/
         MprgMd0srov8/TD1BJhX5ZRXs8KqJ0cbD1FnZ+s5kycwgmm1lqMEFcyTN/nzOTAn6MxV
         RR3NNaTgZIYSiAHQYVjfWS/nn0Z52Kn5e/E5YjPm2fvi7JpuW2sttj3csVNCLwcrcabL
         ISMnG5d/qNuC+2YbWGWfIZOAcwoU8bZ7yWpwWlL7abMhOi4PCFFqAPeO0l+5tL4dMHZX
         bZGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875356; x=1797480156;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjM5evJbyxImZ00IiB+uLTSfcKIT2Xjl5/JgdGjjxYs=;
        b=GFdTCwOfQ8+XRXhEZhzdiHaMiKE2vrLbEH5dfkwuNneXX9zqJMZXsCYdYohbg1v5Wn
         WjKxB/pFjhXZu7DmoVuU2uB5B+vBveCrdvrRYDUidDK2Ywtp8axDVOT8EW/qF7WLKJhi
         3oKHzeVAKE3hK2EXhmPLwj1V2rYg10G2nwnbsebXaBNDAPR86i9o7RFKvN6YNLEkQB4A
         sf15LZkuODS33tmMgqUxIcswvikrkYCUqKoPUTcSfG+688SmW99old6JWVVxTqICaErZ
         KC07eB1i3dmjy6gM81Rwj7WRXgMkejq3A2Zc5549/hHOaVoNN/Sn7ublg1+Y2Ia1m4OC
         XZwQ==
X-Forwarded-Encrypted: i=1; AL+hErFmBAQ68COfalGV0GMqWjhvdM4Y3M3q/G79ZDneB5ORKHxGgTt4W1MYMY+jQ7cQWKvTdN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpfanesa7nO5Q7l2OWbffrEO82aJoaZTVHDexq9Bpbb0LkJ76y
	YBhbHsxcRUU2e/ZYYkM+yXLzg2p3VPa6FqmDlRLGN80lzszXMzc3HZxg
X-Gm-Gg: AZFdTZfJ3LpuXGaoKXBuUxmQGgge33sr6OAsD1SFr+JbWfFnys1lIGRBks4x+IKWebH
	Zfo4sYw3TEEk6KRyNjeyyNd88S0Sbr0tTNdlbUw9Ln4+LL9+Rad+ZHmlSu2qYFhNG22KO+Dzmv1
	lcecbpfnGdOQYVgL7y/1voAfipmiOlVrrCz/8t1R82MgK1BDkZticXjqieCZYt89a0bmnY3GucL
	5LS8x8fSvCJ/+EzdrXFfLPvy92aZzVeG493jxNiGtpl5deLlNMj9d7QALruQ8AGpgrlFW9HBqwX
	WWNGlZOuya6/Elfb5LnjYPoIXRTd9IzLosuN+JRYkBUlTMO6W5YR4pV7xiTN7Fz1qPGTGMfSZiF
	oDEe78RZjouC2Kc7VoUzgSGksk7xafsMqvzlhjJ2ub83lgTdp6x5/BoZdOe6GVF1oEJ9Uqv5ka6
	ABUhXHEL7+TKesG/rmbub77ncC1bA7V2bYD4SHrRfjsas7xdivhLEecf+gHiAPeft2kwPNsKaHl
	KRnsuaedb0kFUR4wq7hhru323/BdnwWx2nnr+Zq/IKkW4DRGvM3G2tHlZ6Vx8ErmZ/a9/hRNe7E
	rjML0Qto8KaMPMy1eWKVteoTrhFxokZjsB1qPNsopVbL7ooKeiU1esYXCvbezRjmqPFw3qTzTHM
	+6CORMxo5a3GhJ3cYHaEN0yG9Dg12uwrVPM+f4MDBvfbZgO0n7j9qoTuZ
X-Received: by 2002:a17:90b:4fc5:b0:3b5:dd3e:92a3 with SMTP id 98e67ed59e1d1-3b86f85829fmr5313903a91.67.1796875355606;
        Wed, 09 Dec 2026 20:02:35 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm1869822a91.3.2026.12.09.20.02.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 20:02:35 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 04:02:34 +0000
Message-Id: <DNGR5I1QUDWP.I4W22D7H4ZHV@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Quentin Monnet" <qmo@kernel.org>,
 "Tejun Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Andrea
 Righi" <arighi@nvidia.com>, "Changwoo Min" <changwoo@igalia.com>,
 <sched-ext@lists.linux.dev>, "Jose E . Marchesi"
 <jose.marchesi@oracle.com>, "David Faust" <david.faust@oracle.com>
Subject: Re: [PATCH bpf-next v2 2/3] sched_ext: Use GCC's __arena keyword
 for the BPF arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-358-g389521ad7f36
References: <20261209222629.36046-1-vineet.gupta@linux.dev>
 <20261209222629.36046-3-vineet.gupta@linux.dev>
 <DNGPIED00U1D.RS3R2EGEE4H5@gmail.com>
 <5380d2d3-c428-44b7-be70-520b72199553@linux.dev>
In-Reply-To: <5380d2d3-c428-44b7-be70-520b72199553@linux.dev>

On Thu Dec 10, 2026 at 3:37 AM UTC, Vineet Gupta wrote:
> On 12/9/26 6:45 PM, Alexei Starovoitov wrote:
>> On Wed, Dec 09, 2026 at 02:26 PM Vineet Gupta <vineet.gupta@linux.dev> w=
rote:
>>> -#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) && !defined(BPF_ARENA_FORCE=
_ASM)
>>> +#if defined(__BPF_FEATURE_ARENA) && !defined(BPF_ARENA_FORCE_ASM)
>> This will conflict with sched_ext/for-7.5.
>> Tejun changed the same line in commit 0a5e9cf2525f
>> ("sched_ext: Sync common and compat headers from the scx repo").
>>
>> Can gcc compile sched-ext?
>> Is it a prep patch?
>
> This series is not fixing sched-ext : that is its own set of GCC and=20
> verifier changes including the same header which exists there too.
> So I guess we can drop sched-ext change here and it will be synced back=
=20
> up when GCC chnages start landing the sched-ext repo?
>
> Making sched-ext work is a whole different set of can of worms: several=
=20
> GCC generic passes hit. I have it mostly working and loading but needs=20
> to be productized obviously - the main prereq arena stuff is still=20
> trickling in as you might have seen.

Understood. Applied 1,3 by hand.
