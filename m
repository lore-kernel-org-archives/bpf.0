Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796260779;
	b=2XashyA9EV5i5jvY14FzOFe/WrsxGMRkL8nbcn1qggxyyEZln8Nvs2OuMViA/e0PR6J/
	 lQ/pn3UTx90HxcLQaxapMjeKk640GSaYTGhBGbVafhSgOZHlZs7Rr1wTm/Ng/bSQWEpkR
	 kIUefV6RFegcwOjlSUJYF/yLU/LGDBaky/vIqGHcN6u0imcqeheZVPSgVA75rS5gyc56d
	 Zjche4QvTwKrX8gQ9wAUNT+tusu3zTsA495+lpgXztK8GC7x56xK4g0VoUqcg+Uwg/iqV
	 GfhOl1zU51Fpu1PiRp5bnqUNpmXIjik8eNMybvoDpfCZY7jYxmp109IC6uGC4dORhNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=1GRJk6i3V66s6Gbd8IiDbO1FlXSGtzPdTmTqbd+/3lE=;
	b=CHwwUq3KcVUoGOGl0C94urJ0cGFidmL4IXa72pCPqcM0MPQzUJPefKN1yIDbmqQ22AI+
	 imUwIjLrQC/Zp7hkNNqc9viYcIRrPwCdhEM/4sNBHsuW056kGVRPT0sCX37MvDMOD76ZD
	 zhOrqVi4rWfACXIvhwBJFaxN8FAT+4dPEHHL5CYgo2RUIKbmRy09Hn1oIKYJv4t/oqVr1
	 2nMtl3rcWULuPb7T3j5Jdo5AJlc78plt6lmlWaVa/c9zHajMSIq6URhmI768cCs/Po5aD
	 t2T+nbREATHaIPW93slZMRpVWQK73CKM6WGMEDMmAvviLcva0OqCHnu4Cno09vjLGrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QxOgrZg9;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A76F606A32C
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A76F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QxOgrZg9
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5630275a91.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796260778; x=1796865578; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1GRJk6i3V66s6Gbd8IiDbO1FlXSGtzPdTmTqbd+/3lE=;
        b=QxOgrZg9wYayWQnBXzxwwIPqdo1y3fu4edUzkXjNML9nVJbGIv6SZLCR1Wz9prp1bN
         DSe13fETC3Lf6O09h7DIX+v4zb4Pp6ryd5wBRU8upkhQ/zYl23p8fDC3EVRATImzP1qq
         z/t+9oM8Chducbt+KAVf+8lA/ur1EoAAIt0yjF5Hr6kxDpJ6wXEXrPjNEVaJaVAgPmyY
         V0/9weQicCbVbNlPGzmrOqBEk8QTurUBiQ1g2XzP+mWJ8Sdy5rfxSUYLkJc7Al9wiBmA
         eId8mK28pdpiAgHpXm/mj3KQRJGowYoHFn6V3TJvx2XOi+bYrU7HF1UrGms6CzcD4uu6
         GoRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796260778; x=1796865578;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1GRJk6i3V66s6Gbd8IiDbO1FlXSGtzPdTmTqbd+/3lE=;
        b=WpFY4TXAooxBj6arBT/oAvOZPx0SB6iUVpoxKjwcITXg5mMJKavNPYwTcAnFCVjRre
         13cSReqVxsiTWG06e+a96MsC1/vhPEVJ+JIlEkzQAD11gOnyfMnre6QzPBXxQnx8LwqG
         4hmUS/0S4rV5+a+wSrz0ihnpbJ8tcfu2wcWwqUvGtugjjb4uOpowqMHNVenCGeiE9HBx
         SBIsFpf/7JmKI+uFFeGnMdJpTiFRpO23mSV4DK/sCEjen067RObSMbguduUGRaWhpJHD
         IafiViisviNHGG179qkVi0kMBpdart6L7gpmOkrPNGguA06XXN4Cei1sXykY85xY0pSl
         ZOjQ==
X-Forwarded-Encrypted: i=1; AL+hErHBEWU0+yvNzX3ufomxhL+UhdFHVhTqToNqs1MfPOopbE/05nbGWMeXAe5dWO1Iy50SpSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6iE6Ilw7M1/ngWG9j1Kqrwm7w2jLg+HI4RjmNywoV+ASVqjzS
	tXtJzWicEEopTdbXAmclQYZhPHGhv260VGVJHGyKKOGc9lPRel+Uh1lm
X-Gm-Gg: AZFdTZdTr3zHY/DhsFfP5IUt/aludFoiMTh1ZxrunPSPGR/W1ZTDczTtkaxbl6HMg1d
	BY16hT6vTNqCqL4AuQZ1QUxXnr1dXHrWe9kScIcubNuJkbxX02lxO7U94QytXF9LdRXdp4L/vfv
	vnQTM3vjLT4YCxmBxPWIya2I7ulhUt2/XIjZvKWwC2d8l7WFR5/x4LZRRvDKqrrZMWecpKF5dIX
	4Dk4/C8LbC2g+OE0k2X/ITFj0wxO47HspVOxtdy9tb+VkJOuia20stCFeDSZNuRSzIq4AyXEekV
	gCCvrELZrcqVs29erfgTGFZ+8Stj2z+ef1mnbFOqHjmnzGRSBhOm8c7sLSEF3Knga44Fv38AErc
	67uTbkqLsV7kPjETQGvgJfNqoeVt+nTWG40dtswBxBuqyedzOYwaYfB2FkQLd9iQJQqw7gMtYFC
	TDCbdJluppkdY1IRMFCg+OeoNlraE3C8JEX0pPlEIH6v50CTebbgxytMY7xeaDEmRZWSta9Ac6z
	cET3W5dfQUeNkNbz+gZVME8aJxA5yyFj0Zz5bA07ajR4PnfNwMHvBOCYZBE+mu6sb/q/Ihm9kDc
	R/wefocZqD46ULNlC9DymNIpgpToVch4eROl0pj7vbzrxwaNZbeECkU0Vx5BbXHlBn2820oD8tM
	pztFAPAgUErBWmFKxh4NmZ4Qjk5pGYX2qgw==
X-Received: by 2002:a17:90b:2651:b0:3b5:b5f3:5305 with SMTP id 98e67ed59e1d1-3b5b5f35611mr2593183a91.16.1796260778186;
        Wed, 02 Dec 2026 17:19:38 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784eab9sm1612144a91.7.2026.12.02.17.19.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:19:37 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:19:37 +0000
Message-Id: <DNAPAX5LYJWA.5SAT1FYRW4NI@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>,
 <benbwgardon@gmail.com>, <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Michal Hocko"
 <mhocko@suse.com>, "Christian Brauner" <brauner@kernel.org>
Subject: Re: [PATCH bpf-next v4 12/17] mm, bpf: introduce
 bpf_oom_proactive_kill() for proactive OOM prevention
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>,
 "Tejun Heo" <tj@kernel.org>
In-Reply-To: <20261202210415.517651-13-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com> <20261202210415.517651-13-bgardon@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 01:04 PM Ben Gardon <bgardon@google.com> wrote:
> It cannot directly terminate a specific task chosen by a proactive
> userspace/BPF policy.

It can with patches 2-4:

  proactive prog            bpf_oom_ops handler
  store pid in a map
  bpf_out_of_memory(memcg)
                            oc->bpf_declared is set
                            bpf_task_from_pid(pid)
                            bpf_oom_kill_process(oc, task, msg)
                            return 1
Drop this patch ?
