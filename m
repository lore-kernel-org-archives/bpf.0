Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053224;
	b=dQ7PdEeg48tgV7tId45gDb04CEeir3wDwE5hgTFLGoZzKsUI6n5ISIfabBwVpYxmQA82
	 mHAmTGzISEgRX7leCLSnEsr3spe8mPSq5OuEVj5bPxMMSTKFs6shCUXlefwy7WKX8u3VA
	 Ro9XWDyO0YYb0xWu7x3ox4T/x7exB7NJCPqszkco/adjqgRVXjlFWNSDViOycppP5LjCR
	 zPDwjT+Mn8zL2+FkP8VrU60oD3sy0iylLdsv93YCzHSf4CUKUNSiyjXfWnlXq4JEoKE3O
	 6TC/1fh2SyiPt/+6//y/ZUmsJu0PVBHAk2MyjYADbZ94GgrRtL4ewW8DR5oWORT9IEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=BLILBBmpJ+iSWzrw4k8I6icaDh8AHrsWcShbzfHM+2k=;
	b=xfoqMilNetI0X5JKzKhHJoRQSAOsdW/J1cKKheLPpXWR+YLGZBeJ6VYVTbYKSz4y4pK8
	 AjwWY4EPSfDu+h0x6eSYRR8fD5Zg+ESGQ8x0NbcnbCiRv2Csuh/5q2aO8sj5zEVcRREMK
	 6rcDjOe88lZ+g1d7QuJy/Cv83Zs984LhsD+sI8Rx1Unm4SzjQjUGpUIXpDe0TbrK152W2
	 grjy5xOJ00GKPnCR7WADxYymIBYGB3DFN2tE1Ov2lSTCRsWnfWIH9JY5gAhvnBrHm30pT
	 MYmkC9Fg2hB011qqf/7f9O4k3BsudPABP3gToj8kwmQ9vwhjFjUrmao7WP38TiVM02w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=a44uvX0B;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8EB606A325
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 15:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8EB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=a44uvX0B
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67990a45e02so10857248d50.3
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 07:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796053223; x=1796658023; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BLILBBmpJ+iSWzrw4k8I6icaDh8AHrsWcShbzfHM+2k=;
        b=a44uvX0B+op0mClUgmHQ+MIbWjy/LvT0VFLYU/kzYHDomjhM/mbr0gsm1+FDYlutlo
         XiAYS7FW+m4wC9Xoyh1TOgSvZWeMumBn6L/4A9tNInvzv2bATCLPR/sQAA0i4CJobqH7
         manCeuz11SRCLVolfPvdjRlhoD/cc/0AdvPk4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053223; x=1796658023;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BLILBBmpJ+iSWzrw4k8I6icaDh8AHrsWcShbzfHM+2k=;
        b=Ck4CL0m3qoO17QNXMUavHAzQGqN1lhJjnyMzIZKRNJZqZUDkWD5NJC6NVnp4gG1/h5
         i/Jvg9PDlAQGB/TS0yEX0fftcqoAoLKYUyV2amIzOmfAMBrVqHkzRq6SgjY1OLNmyM2C
         9Njt5lK1NLYsDhbb7l+2TX57If6YeNvCqCDPjrNhCqtrflo9oJLQqpvJpQGhuEOgQV8Z
         fOh+vqy0ABi+EVeIiYk1hoB14o8m5krmgFZssyE2jcwiYMSfggsl4too34K0RjSCOy4u
         KW3JAJ74B+Vesw82zezX2/3PwnrmZG8b1NlnA+F/X3SBgiItyQcjhgT4dyTZsEXisMOD
         1mCw==
X-Forwarded-Encrypted: i=1; AL+hErEhH6MVKjVunLYVINaynNZa/yTd5e5NPzgNZUG/HU3eqxCnAzoaOZh7y0NO6AXDrEjCS3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Mcs1dv2QdFCveMtl/bx3ps9R+XzoMKRutAx3nV4YRrt+DzsZv
	nZ+7p3ZD+phurUFHkGTzoVaTX52XHBrZTqPcCxfkjzoX0BaNsPHK1/CcbMwBrwRUVwU=
X-Gm-Gg: AZFdTZcglwa4U703lCFL/KFPZkrrQE/WKwbq3LBOHVKzG6HdhfQcnCTx80iOkH1MtdS
	R44VawRHPeVe23Y+c4BEoL312xpb6q1bCi9z74dLmoW9wCHwOYQ2viA+WJ1OlS7bmjck0DoYbs4
	NwHStryvKSpg9AEC2u+C0KFXqyzvqtVVPnqB6SJ1XNJ7e9uLO0mvo0vjtQxce7Bm0/PXTzGoUie
	+bxL+5/GpgoC0ndgDbEmu8udDK535vEOGeMIHxs98aTmuiGymu9SaslB2Ar95wm2szgXSKsD9GV
	PxdR9inKRb62RK4EggIpbtKWbjJY8c7CykHWb5Dn2P+VN10VgvCILzLL4V4LncBE2gA/IeILM85
	p6pv7obJ6ZTMSkUeR58ZJu8sh0TB/rWnDjHrkdVQhHrapvFzXF1KqTwMiOdmeFVnVOuMYq5gS1D
	XnGl6DKp1iH2p4+adGaPgCCq0W5vQkiE191ReGXCkIMjoX0p3WmQwL7BBeLFErGML0fT4oOLBdV
	B55Fs9Nh0W3/EzXBYtB2BwLDq6K5RaG9rKWcq+ZmIGyAypVcROaX680MAo8sTXRPcDQUMi6COzb
	dlIToLJougRUWVJGa7RBuA7D18OeQ3USPSjtU2H5wmIiq8FJ/r2ZzmpiLm9NkvuqvUScVNyxTew
	eC4Bnpee4icle/4fBcGCTL+PD1pUPNppyzFt/rZC55QXkk/Arqo2AcEVvSiiLUXAd90NL57atoh
	uBsl4hwJ/T5j2GT5OoTUhGxEWSQHImCBQUTTrsi8KJp9LuvSUeAeWnRpzVvYjjkbAFrVdFj2FoE
	u7Kc816EcSeRNoNsxwvgDc=
X-Received: by 2002:a05:690e:4893:10b0:67d:d80e:bdd with SMTP id 956f58d0204a3-67df4439a23mr10664172d50.51.1796053223288;
        Mon, 30 Nov 2026 07:40:23 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b7502sm15404611d50.20.2026.11.30.07.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:40:22 -0800 (PST)
Date: Mon, 30 Nov 2026 07:40:20 -0800
From: Chris Down <chris@chrisdown.name>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	=?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
	Serge Hallyn <serge.hallyn@ubuntu.com>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, driver-core@lists.linux.dev,
	cgroups@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] sched/debug: Drop the "..." suffix from truncated
	group paths
In-Reply-To: <20261130075842.GI2668804@noisy.programming.kicks-ass.net>
References: <cover.1796009856.git.chris@chrisdown.name>
	<e862fbf44f8775897fde00c76fcf111f4ab87857.1796009856.git.chris@chrisdown.name>
	<20261130075842.GI2668804@noisy.programming.kicks-ass.net>
Message-ID: <aw2Y5DfD5_AkM7Sl@chrisdown.name>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Peter,

Peter Zijlstra writes:
>So truncated paths now look like: "...oo/bar", rather than "/foo/b..." ?

That's correct :-) Since the leaf is usually the part one cares about when
differentiating long paths, this seemed the more useful end to keep
(thanks, Tejun).

>Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>

Thanks for the review!

Chris
