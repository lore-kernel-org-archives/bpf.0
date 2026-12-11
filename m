Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021681;
	b=rk68qELwGAODpq4yJ29lZaAB9VZYuCy3jgNkKNQuSOd2n05mi/3sRtaDslbuEzGPD4f/
	 E5kCmm9onixnRwb+JHr3MoiwhKTw6SjaVclJha29N39VaA7RvKS4ya9u8PJeGNdi7yDzb
	 +u03Ga6xTQ1XPMr2g66H5GKP5KyktuVETCYj5P8gQEALdHyy466haKT5j4pSkGVJjiVL8
	 SJDgMMERSwMJde0ewiq0u2xnDT7exdfQZPR/EovGmIVljuYEJpsZJKD9Hkiod9cpLaw9+
	 4NIL++drzeMgp9iFYfKVdjB/OhvM4vAxgo6ISmKmWN2AA49840QEFB/fohuPtRYuipg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=RDpEbqg4haURPt6BRdqi7B79edhM5yyEWlsZiBHjvPc=;
	b=P1BbLE6LiMAM3yYQPVFMYqUqagk6+OCdgeMIn9XcKGj1EpvRPQ/uRwzobov4M3qOr8X2
	 2AC0NpkjRcjZdgSmTqxyxu6T33S7kGZj5R/H/PmQUMoSBYo3flJ4K0NsOmgGjpOagfTbD
	 gKZ7kmMdsY4qhr1zz9pR+JBXf9QOv2l0C9wN6/UQ+naMTI2GQoXC4sBJuIhydBQf96+jS
	 nzwDCeDyBGfvZZywUT+fm50hSlWXY0AEEqA+EWt7xT+pIU1UTAuv6AVjJFFYRgdujmohn
	 tPUIW2P8LF4hEx+Rcp5mFqJZ6thahZFbVSqycu/h25LuchizP/FnimqrZt+kJN0tB+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYWPXxfI;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A96606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 20:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYWPXxfI
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so515788137.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021679; x=1797626479; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RDpEbqg4haURPt6BRdqi7B79edhM5yyEWlsZiBHjvPc=;
        b=rYWPXxfIMO0VYz8mLJSB34/qFEXyvUs6+W3Z8Z21B4GlE3pu50N4WUppJtpdIQHo07
         lwJHckL84tIk9VYD89Hrq4IKJIbZWuoC+ioGdZlbjfjM6M3+VA9rTyttm8AmofKxoS4C
         t8Eb2/xhs1F45P2hsKSxEZ7lpZBz+t0i9HJIYxRwQkkeXg731PrYJVy2FFDI5lrzPzCr
         Lyg/WfKeLt4W9FBgiOaPf1xmbjTuAKSJEGJB6tRclxultt37r+LmUYR1woBdHLKYz10R
         emgxV0yxbC6uidrC598VxjsY/V1V35ME5YSyhp8jftzn56slkdvZ6cFph0AtEye3jWdn
         0+9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021679; x=1797626479;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RDpEbqg4haURPt6BRdqi7B79edhM5yyEWlsZiBHjvPc=;
        b=mJGO9y7/PXxmAZGJ0xxFJNOMJK3a8RrZcHMF68eblRtrsso08Pq1jKXyd9+FwJMjsl
         t/HBkvQXtwO+oLVXph0BHPVVFJhUP9IN0RryKJXVU78X0z43KJ4AKOyi55vxZ6abQ83H
         DvIC1TWrhtpfoV0JdjtBSBquwf55t9BI86V2gN0EuxT196hy7SQK7MAdZ9r9PSqxdUAr
         iVsxR4VVr58A6WjL2/ER7KbP990qImMQcqRhHkpmlmtsUpi2DhoRIAZDe4/aXM0VaJrG
         08G9QaG0Gu0Jn5Yj521dTJS4PD6xOJSzuCEeyHNv7Kh84xSrnFCNjTaT6vSGkrPYwNph
         qnrw==
X-Forwarded-Encrypted: i=1; AL+hErGxbh5H8sA8rPnxDKkA14Vby/La8jnofuDheqsDZQR/uAQZtfq5+AjfY+hodKfQbhbKgj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFltgjJ11stglQ+wT0fjlGv91K/tY238O9KljNPfdkowM3N1Pm2
	38D1Eh/e3Lc+BBgraKOwuefCgEnO2ITZpmmhCu97Zu6FCGL9U2rfmv9e
X-Gm-Gg: AZFdTZeUnRETTvajG/UobtdzB6ESHN3sWhE0FUwP85rhLZEdR/RxZjGtkX/V+ME29ne
	2ViFllnPMCnhyeqra3vMakU5ACG3sxeG5KpczfqgqzfcnG6NyeL16TSAtGCnraJg75vReYoL6uR
	66P7ytns/cVwNk3PKXdHvlQn1LGPWTFURNtGKiVepzywVvuBlZGrFFDuZvXfkYBP8Uc4VDiTFUw
	dTdLjbPdOhVDPmKIWfi3u9XWZukwd5kSvsCk2DdIJ3yIVmKoHa4aJmeOszcDQqykWcdTG4muUva
	e482y1n8wSkOIn436npcYS2OvydyT9KTLbsesOMARQ3F7bGUrLQsCBDKM5pnTkrJNEUHFAufM3j
	iTmlIpvG+ho8RLMjKv/nzlpcd2yi8+JtsFgaxBzC3hlgaH0+fbuUomX1xrpnPaI18Wv4dM+qXXs
	b9eBbnCq84ZGMbAcBbSJ6E5NDVk4TXiu92ZBRB8fm/13JdDf+82HJmG5ZdRsbDZpC54W9G80AnG
	W50iSEaV6LTs+M8CNp/RuJ93i1KNZEVed14ZRwfDrrE7Q6JFvK0ZF3nyQ30daEbc2rw/l2rToUO
	rTFsX3OMN+gvOl0fCt9s77W+s76lVdlsrHIV/GvPfJOD+GOX9dXnILqUqX3PPl1E+XCXi4Y6XA2
	rS88SvBXse7TdspAb2g8KbRg4SYK//2KoNA==
X-Received: by 2002:a05:6102:5cc8:b0:7cc:1ace:fd06 with SMTP id ada2fe7eead31-7db73132987mr3048727137.20.1797021679442;
        Fri, 11 Dec 2026 12:41:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d330b63sm1348931241.12.2026.12.11.12.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:41:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 12:41:15 -0800
Message-Id: <DNI70OZ3KVNY.3POOM468KFCKI@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Roman Gushchin"
 <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "JP Kobryn"
 <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Lian
 Wang" <lianux.mm@gmail.com>, <benbwgardon@gmail.com>,
 <bpf@vger.kernel.org>, <linux-mm@kvack.org>, <cgroups@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, <chris@chrisdown.name>
In-Reply-To: <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com>
References: <20261209183232.2129429-1-bgardon@google.com> <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com> <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 11:31 AM Ben Gardon <bgardon@google.com> wrote:
> Is ManagedOOMPreference the primary usecase you care about? I ask
> because I want to understand how you envision this being used, given
> that the policy in this series is invoked reactively in response to a
> kernel OOM versus in response to PSI or some other system. (Though
> such triggers could certainly be added in a subsequent series.)

It was an example.
What I sense between the lines in your response that you want to land
infrastructure first and truly useful bpf_oom is a follow up ?
I think we need both from the day one.
Production worthy bpf_oom will give high confidence that kernel side
struct-ops are solid.
I want that bpf_oom to continue being developed in the tree
after it lands.

> I'm somewhat inclined to only handle the ManagedOOMPreference
> initially, and add the pgscan_delta stuff in a later commit running
> proactively off PSI hooks or a timer. WDYT?

I don't quite get why you want to push pgscan_delta to later.
It doesn't sound complicated reading your discussion with Chris...
But I'm ok with delaying it, but, again, bpf_oom needs to production
worthy. Something you're proud of. Something you would recommend
people run in production. Maybe for one specific case,
but it needs to be real and thought through.

> I'm nervous to take on the potential maintenance / compatibility
> overhead of claiming parity with or, similarity to, systemd oomd.  Is
> that valuable or would calling this just managed_oom_preference_policy
> be adequate initially?

Similarity is valuable imo. People already know how systemd-oomd picks
a victim. No need to promise parity.

