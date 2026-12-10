Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882967;
	b=kkPlPpXLNqJItf2NRuExmOnTuPrvUa8kjpyvBnRGLyFKMIbI7WZJ+gApi2GqK1fzFrCe
	 LZfwekY/tFBrYqJxS+9CQ115yVAiC4cUudantXwvof70wiCS+CL6FaTYvogzPFVCEVQKm
	 5umWYki0b3WDBZrKA1T/HEvDF+mTlQgmWRXgqjxi3V7gnfZLAgZYp9j3tGys8fbs9jYQa
	 9/a8M2njYdNHFSeFWiYsMmGwjoE7m5483JCIntGJ6+5SHyobTrbI1MKoD9vft/sc/4kTU
	 sHXWuqLrB3F7q5aM0qFLIaUy7cSoAszVivUEFvzmjTvsw15RjhfoJivxDMnpnXzTx0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=xId1fOsnB9cakwseE2Ttyi4+LbN8ju4fdCBCp0vqcno=;
	b=24jEXYwCwgkXvks1KXvaeTAsl1tVgGRgYWCZVwHLal324NAAz/oDNfyE93spzeJiljWF
	 uWLpKH8zUj1O95/nXJY/eNH+aT0bbZrIZIqxdDRGR6W08DbG7q/dSg1DWIHfMcManqe/r
	 jwzcGkG5pUMbUSRHzf7lvbhToZvyzoMZ5N9FlSRx7uObd7NAflTgpRnOmtB3kWVb1NCmh
	 8dkRj0R2LIKPeY1lKuxa+aot6bhj9StfxPGGKtk+TcoLDSOlAficxJFzzbxJCQ9w0aZTK
	 FhZWPKyzZRZCX8lZP5dXS+ReWjoYJwFJmnmFBkznOVN0FzjK92megMx/utFgG5J6eXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=M8RoeNUn;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368C8606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 06:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 368C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=M8RoeNUn
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67db3a48dc6so1662740d50.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 22:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796882966; x=1797487766; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xId1fOsnB9cakwseE2Ttyi4+LbN8ju4fdCBCp0vqcno=;
        b=M8RoeNUnAQSxWlnXHofu1zfwsaERZHbzSXSFEOEiydCh3WxI8ORI1Bwim74y5pFKOI
         Lc2TQPruihCSA0veA3DRdpKO3ndZkT6UZq4k9ivhaHSQ9HWaD/SpIpq3vP/+FYZiwFzt
         P3BUvpQ42slPglUbU4aLKsrE6/o+yVPiqnlAU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882966; x=1797487766;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xId1fOsnB9cakwseE2Ttyi4+LbN8ju4fdCBCp0vqcno=;
        b=yFkiGCKVFsw1jTwl4GlNZXExkqoq8e4Ea6+c+tgoOnOyFHDRE1H4kokzhg/C+TjK43
         lwI35aOSqhB0QrLh/NOs8oLt8RbSH1lrtoTqvMnhHvAYmyKvoGdAScep+KqxoMIpnsB0
         8jQs09jjp2ikZfIsabkH/ybuA/g0WHNOFVC9DjPfZDeKKGLtyQfRj/tJZ8bky03v+xZ/
         LUisAGYchcelnl/YH5rIsCnzuf2HCCnPGWztIdTZRL7H8Lf1rwpSrbREgIQmDsga4vWw
         Zx+lroMkUHk++d4P5l/sP+T/IMSaTqXd8LLeuI0KMfcq7IbfbmqrjS6aa/S602kJR64X
         rKjw==
X-Forwarded-Encrypted: i=1; AL+hErFioUyzTTY59j/0PKOn9xpp+tavOcyZrH8q5Ftn8I9N6bQlK5Ro+vc+oSAXymu9GLCdTN8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kEQGtyC4NaXlH6JykP7YAPi7pfu6xbvqvGrLNn7VrSEsx9mHe
	NgQ7E9AlIioCLai5nCmviIeenIr1p4psSKigo6ziXWftBlWLhx6c/x6OWuXL4dgyIx0=
X-Gm-Gg: AZFdTZc/VqEmyPqqXdXq8tbA8+7GkL2CQeRXyTCqiLeMYc4fZ/B1LOrBif9cCz8QwYt
	dkDlMZhI+nhxIYMLmbcvmWbk39b17095+DEAOktZpsbxyrmtsyDWI6Ntu6lX/j9CbQns+OwdXAu
	lS8SERpkaAdGsoOIgOdxGkwEHERZIOPq78mFSZLLKZSNIFZ53ivXYJCr1u7DjHTKaBh1xropBo1
	kWLnK+GObqGu82ceogAHJnJnv6uoQPGypC4DcEJk01htadsrpD4d4uCjdhIG+iyEP1q+ZeFQ6wZ
	wKHbVO/JNy5dWj7lRUeiXvTzYZZVTZF7NRXPt2Qck8NyZOMnbYTzr+6eGtETvIl9BORwJ21aiKt
	5kwqB4VjnkRISQMoHr57JFFkXRX2PIEHXExA5tmMR8v4WhIaPhA/EN3tGPZbBAV/jUC+aXmCEIn
	v8zGAIZ5sip89somfrpI2ml8w9j1tcRoM6QAh4DxwPjMLrDHls9QVwBMGx+pOsGXZMIMLWcZMGl
	9MZsJohHl/psHuI/wEhkJLEroYKrqomr/DJvtr7dh/ujcINYttLm8GDoMGndyu9TS/Hlg7JWxC/
	ls5/fnRtn2yzOIUhURS5KkI2XxqIj4g94By2mS2YM+83BXUX+BsRAVc+Rh2bMo5KD4djNIVP4p3
	YmH9m80DZdAkI2af1EeHahunIs/eU1vvPQibMXEamHj5D6U5tCVcE78J/1UN9z8plSnQFLkiMBO
	2xljTcduwzwwMeM+foHqKaG/B02sAzq1Mdx+quii/TEqPfhQCfmmZrCFhwfdORR68Ir4yK/53t2
	t4kvlW+mruZu9FDDIqg
X-Received: by 2002:a05:690e:140f:b0:67d:bff8:c405 with SMTP id 956f58d0204a3-6802d971a54mr1975403d50.5.1796882966141;
        Wed, 09 Dec 2026 22:09:26 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6d12sm2434617d50.4.2026.12.09.22.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:24 -0800 (PST)
Date: Thu, 10 Dec 2026 01:09:20 -0500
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
In-Reply-To: <20261209183232.2129429-10-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-10-bgardon@google.com>
Message-ID: <axpCEDE0qg3Q4EhS@chrisdown.name>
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

I thought I'd chip in from systemd(-oomd) side. Given the title I get the
impression there's an attempt to instil some amount of similarity, so I
thought I'd have a brief look through and go over a few things I saw that
are a little different :-)

Ben Gardon writes:
>+static __u64 oomd_pgscan_delta(__u64 cgid, __u64 pgscan)
>+{
>+	__u64 *last = bpf_map_lookup_elem(&oomd_pgscan_state, &cgid);
>+	__u64 delta = pgscan;

This is a little different than how systemd-oomd does things. In oomd we
rank by reclaim over about ~the last second. Here the window is since the
last relevant OOM. So that has an interesting effect I would imagine, that
an idle cgroup with old reclaim history is much more likely to get killed
first.

I suspect you want instead to have the policy have its own periodic sample,
eg. from a bpf_timer.

>+ * Terminate an eligible task in the chosen cgroup. When memory.oom.group is
>+ * enabled on chosen (or an ancestor), bpf_oom_kill_process() delegates
>+ * recursive group termination to the kernel OOM handler; otherwise it
>+ * terminates an eligible task in the chosen leaf cgroup, retrying up to

Hmm, don't you want oom.group semantics? We also do that on OOMPolicy=kill.

>+ * - user-space-only systemd inputs such as ManagedOOMPreference/xattrs can be
>+ *   supplied through oomd_policies, keyed by cgroup id;

I suspect like systemd-oomd you will want to only honour these on
root-owned cgroups, or users can omit their own delegated subtrees.
