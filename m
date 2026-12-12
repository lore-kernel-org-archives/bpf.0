Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100853;
	b=30Br4sJzP+QTxwFaWNbdvgsFeylgqL1WTDJqMYr/Vyn0COBwXxqFtAasfZRuhvFxZ2LM
	 whhrj7v51ZWlMIjlOiVdEl0Sknq2zJLhMeGbn0YkWqTc2pmNPPJIp4IWlDhIvIMrK9Uzg
	 F/OiPEH9sVR3CuTyJTSFfl/tmBBblS49r2P/C1hetLe3mZrmbCIz8uzjg/iKMs8ZrtiBF
	 hyGruiT2vfm4O8JuMf30hpPIcMaHOxtx/GnobE13HxMMj2QhKFn2ysjnBihBn+yHNz5ZA
	 cbQF88gwRnlCSqAVMAnQmHZkrY1EiwJqrH9M+XcfPrfuH9xaxa/MHCn8aafueKwRUyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=cIYX7J07Q25cwgs7YXXjDWuxvKUstQUnZ62PWDRziVg=;
	b=4YHk1tMIMARJTT1MKnhu4DBtarY5dYM3pjuXNuL7N5ZSza9ZEPkDuMgZ5EdzHA7Z2/b8
	 QAsRo/oloF7tmXGpKFWVsKo9c7Y2kqP2nTWR6vD0gtWklGWJIlAkkbfmbNGqxd/BxYHfr
	 Ur8rDILSNq6Ocr6a1TOeFUDQXrMGGecfrxNVYcjZZrz/xLj3W412ZQ9n6Z6wfvf+KAYg/
	 4K7HU5nAt77xN+J9zNTc2Wxal9JA8R3Rrxl0aP9hEHMjIK/ONp5FWsaUnEsNWt/DbPgj5
	 89o8/EcFGFpg+iaNry//YNWnjnrBQE8Na3acbpw0rRjnFFH4o+ocTxfzGBseBFLTPsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gdFoaz6I;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602EE606A31D
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 18:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 602EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gdFoaz6I
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so22732265e9.1
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 10:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797100852; x=1797705652; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cIYX7J07Q25cwgs7YXXjDWuxvKUstQUnZ62PWDRziVg=;
        b=gdFoaz6ItvnEMrx96k089dm30pcdog09cW3rYdzLAFvstLjgo7VA6ckBJfssZWMD3x
         iOBjeL2Aug7YmkLwHtfLn1Turzpf1JYvPhYeS9EMZCnRPuMDDa1q+ZbifFjNm4btWmNr
         ZkITyjdgc5068O0oeZP2tPmLwMrrPruGXCYqA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797100852; x=1797705652;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIYX7J07Q25cwgs7YXXjDWuxvKUstQUnZ62PWDRziVg=;
        b=P0c3SY8VRDLlIIgCIwsAoH5RwQ0pgSe6zaBJ0NXel2VXTzZQ9TlBUILe91xYEvF/dy
         zAF7f3HudnLeen8zC1H+kvTKuHnj2dLIioBjgqKwux/b8myuGAQXW4HOgFb6I6HX0JBX
         Cco4u7FPSS27nWfVwKIhHsZ/MgbbQQyuXMeZ0xxT6IgG38V+b8Hec8xjY1VOVrwbA56F
         fRmto+VOPYRUexANTE+++VkOlW82lbtPbbHrITbQdgKQo7qOeab7YykP7LDqgXYlH0If
         QFSYWC9ulwSQVNo1CG2hfl0E5GG1n7dUJ0eXdaD+c23rcUrkAMhEsqlhHth+CujLEO1S
         J4kQ==
X-Forwarded-Encrypted: i=1; AL+hErHL3wIujDUnakysn5hkzhKQOSL+KwzLm9EfOP2PpPFQS5yNbvm4g/2Qzp1DoqZIZrjuOF0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/s5Tpriaqb/UCc6ngBMamKQtRwPpFbURfIFmobc2zA2ipjMj2C
	VB4vFrQa3HPzTjfiUsOKRnmmu5v+VAUiRFvIa0saIbsifxrw6+lrIiq42D/yzKmKFVg=
X-Gm-Gg: AZFdTZdT9u3gMxziXi7ODthwTIkg+mqncOzQJdbZkY3up3jCqgJe5GlnHPzoS94HtQa
	LKIzgefcnvKR5CM5SjfaT8ESYGRCaDhVrZKAK08gQ/OmlIMlo4BXxNN9jmqH1YZwFGU/54WOdYH
	LT40WAIZih00ng1h0vEH+Qif3Q9Bv/CJGiiyg9aNfZe0uV0KWHwV1D8FKa7qOxOrko6XQfq3N5E
	Lle9cp2QH+dthe7o8f7drft+hNcCJO/op3xCSo/psxeTyxqKDdReiOj0IEQiNfph3dcaMtTHxy4
	UdIE7pww+I42CrqmNAFX0CjP6qflDUgMys0Rm195ADQbPybAUlwqyFKTOPDiVhfovt5R852IIji
	6UVwrmDS0JxKaAcheAzf/0UBHto2L7g5F8pp8w3j8WPaVaBuXwMuJl4loFNk6T1sVoeJW47pYQJ
	jpJ7WSKLqdxL9fZyi/7Q7pnGPOFdBBu5+5OXZ+4jVyCVSLu/NLb4uvZw1Ax7fhOgceOWaPoi6qa
	6axdwGycTlvgOrJrRlnFTHvEsDiHzpOBOuJHLdzAZ3RK3CnC52qqMAQqlGvTs2p5Rzzc4k0YaND
	VxYWnALOoMUZ8o8lktYZr98zAWv4b0cNOSAwwtLp79EUExYWGE9Pp1qSVL8GFXWIrUfxrMJSlwg
	ZOTuU5214437QNUQSAO7Z314blYpXXuhBasF1VDPfVAvHu6yo8YpugJ+D+EICj8g5QdOv89mNmN
	ZYxif+51+wPx0XJVUDIq1wEvD3ycSVCk9kws6Xf95HF4GuDwaXGc+aeTw=
X-Received: by 2002:a05:600d:4:b0:4bc:38f2:7022 with SMTP id 5b1f17b1804b1-4bc38f27139mr12467055e9.9.1797100851698;
        Sat, 12 Dec 2026 10:40:51 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469c03sm210738675e9.5.2026.12.12.10.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:40:51 -0800 (PST)
Date: Sat, 12 Dec 2026 19:40:47 +0100
From: Chris Down <chris@chrisdown.name>
To: Ben Gardon <bgardon@google.com>
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>,
 JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>,
 Josh Don <joshdon@google.com>,
 Sweet Tea Dorminy <sweettea-kernel@dorminy.me>,
 Chuyi Zhou <zhouchuyi@bytedance.com>, Yafang Shao <laoar.shao@gmail.com>,
 Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org,
 linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v5 09/13] bpf, preload: add systemd-oomd style
 BPF OOM policy source
In-Reply-To: <CANgfPd9JqJuBnbGB26rj9SFVDJ45iWsoP-z3mpKDOKnPxk50kg@mail.gmail.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-10-bgardon@google.com>
 <axpCEDE0qg3Q4EhS@chrisdown.name>
 <CANgfPd9JqJuBnbGB26rj9SFVDJ45iWsoP-z3mpKDOKnPxk50kg@mail.gmail.com>
Message-ID: <ax2VLxjzUfsMNim4@chrisdown.name>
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

Hi Ben,

Ben Gardon writes:
>The divergence here from systemd oomd is that if oom.group is 0, we
>only terminate a single process versus systemd oomd terminates an
>entire leaf cgroup.
>Not sure there's an obvious answer as to which is better in this case.

Yeah, I think killing the whole cgroup is the better default here. There
are a couple of factors I think worth considering.

One is that systemd-oomd defaults to OOMPolicy=stop, which means the
manager stops the rest of the unit after an OOM kill in it regardless of
oom.group (OOMPolicy=kill is memory.oom.group=1). So a single process kill
mostly ends with the whole unit gone regardless.

Another is that in this case the policy picks the cgroup by its pgscan and
memory.current, but then kills the first eligible process the iterator
returns, which is usually the oldest (probably the service's main process)
rather than the one actually showing at least some leak heuristics. I did a
quick test with a facetious setup and in the the first OOM, a 56K parent
was killed. It took another OOM to kill a 240M child even though (even if
it is not the cause) that would contribute far more to fixing the
situation. By contrast the traditional OOM killer went straight for the
child.

The rest sounds good, thanks!

Chris
