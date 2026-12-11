Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797019667;
	b=VNZ7m1WcaAU5uqD+FTjqJIR0BbYI/LFI37ISNn8HDZU69M6PYaQsa0Qob7PFlvk4TePg
	 Qmw/XHm5IeGCQUE270wRIHny/w6Sn2lv5uD1Ge3QxZWb1Mz/1V4Azvoc7mRuwykp6Tfvw
	 yAJ9Qe4SPOvXJOsks2Lk6Oy0330fihfSpRd4NbWWwpx+Ywu3DN1KaAfHBjhKK9PLkrapE
	 Tl62aqyXkJ0sC03oWEPhJhKp/1dPCYU0esWsLx+9ozD50K7VGh/0RNWzK03fUVl6PcKJL
	 cNk6/xZN6OGgLX+e7as84hpzUEn/mjVbbwu3v2XasimScmTXLvVsLZdNEHdSCLAJv7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
	b=q24+hJN/wCHuvyD3xiDYatS15Ke1EaUNiDTW5pgV++OEjfuNxQA8Bssxu6OTeLf6xkaD
	 zs6yOh/cOlGLicx9ADWJEZ54HBE7JDPu1k+TiYjAtscj555bcIiTr/mmQgDuSgMNFYirs
	 10VvvdEVYgViOQHMNL5lmwg7DNG6eRlv/Ji3NjnO3+QRadT8bOQOL8rTLMY8SQRQ2d3GV
	 NxE+JBSRG89FOkkuiRA9JMNypnxFI8x64wErj9Tp0B7XHfEFaV0kSCDC6ZBAGYsoRTzCp
	 iJqNBqOTV8hnLXmXPZ6zgoU5mk/b61/S3kq5TFd5pVXEGqIGupYhn6DztgUWJVaKtwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TGJbjBVt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F1BF606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 20:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F1BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TGJbjBVt
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc29f6040eso8392805e9.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:07:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797019665; cv=none;
        d=google.com; s=arc-20260327;
        b=rd3+i1ZJrhnbhMC+w/6TsMKhOjvre5Wu50WGnCuICVDVV+B0zqjpartOPWdTw15FOO
         laE7EHM7kqOh0qCh30dIRU/4MLniYVr3kYHJmAA597OskIBSCHLk6PK+j8a7ZN0rFT3i
         ugQkqb/VtDHeCUxxrMOk/BopA1x44GxWXFnb9kDzVrty684eDvhAQnE+igEGMfTDy099
         xo3Q915xgBfk9ZfP/q1Bwh1aaplCPcuQG+wDHJXP2xpY+cr/tzEScCe1pBC5LC6l8ID/
         jM+xhac2Xl0GsJ/VKo1aSn932nTmiBMRrZNj9uehywqX65vU+B2pSpmzrgk6sV7ewnsI
         LwoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
        fh=BVPWDId8OO7eLm/v3rFuv21Xk9IDsmrBD6N/sfqFEmA=;
        b=B5TXvPmrRJz846/HcY1kzbMxTrPiQCYNvVUEpX4RMufQElj59TNAxy9PU4QglgacKV
         GBflqVDc+Q8OHI3Pd4rqpj9pv92wSm4PgwVjTsdKtCl+126uFMro9W/rOB0AtAQDzu3X
         zIUxpgspFnqYgKOCzLtXNBKR4OHSLwiRDXAjfHSdGHv/PWQjmS6NI8so4KYqKJ53BSmJ
         0lIhce8HevYMKU2ZFopqOVAcrBLArMvPXxTEMl8y9v27x5C/jWicm0ImfhO6QBAZrtaZ
         ZFJmaym7e+jts261kQm90mmTqcKLCn6SPYttpZY9lD6NGqBkMex6LYw9jJB+rcBfrEQm
         RGDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797019665; x=1797624465; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
        b=TGJbjBVtV1i6tGtUaaN5GzDUVDrb0i+9tNVL8ZWTYMsxLyOre2y+dWRBDuLCfM4nfE
         +zkDe/oEfclk0gHiLhZH9AYd2EoljWwLp+EdqfAMXv+3DvaScfP3sAz1xaOno0d/WNkt
         Hzl9phDMFcdm6PoSY58wgqnLYA3ooPxCKEbceV9KR90Y2RXd0yIXtXVp3PCn+818EFFw
         Bw8P48+dtcNK5TWQTSPs9tJs8dWKGufgtI3MU2HK7ljko9PIWtZVjc4Nw5LhW7PqQEwg
         gURPql+28l600wE+e7MUKt62VwTAzzgIIZA8sV8jLKLuZwhKlGUDqm7eX5slbQZLm9rI
         UWLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019665; x=1797624465;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
        b=rLAEku2wAocrID/ljclWHnfsQazn0QlHPrUw/YD207WK4AtRMIPXxYhPUf20i6wM5N
         eyDJaRQG/377za/NpgkV8JRPqcaSXa+8jM23O3hNktohwIIF63L3eQjgjEqtupFnHvE4
         XkONwfbfiBCvLhmADh8T7Y7iK5kn7wgoryos1g/u+7xhEkO0t4CS0tjKzAJtCBHFh+1f
         pu+YzDfYfw1qQmAuf4N8CzoiUJdGl+QX0KznthbHvxXD8e5QVvTwq50iA6BSIDRjRtBa
         pQqie0I/XeXzpFE7WYOqEUE9bgSWERc8j0Zh5OwTmyybfZU/6wwJ0FZKd+plPw8b72/G
         uxDg==
X-Forwarded-Encrypted: i=1; AL+hErEnSUJZRtSzKHy5C+h21BtFqlYoBIdlhIhiC1RNJBcnKgtTSmSRFGb9R3HrGm+iXgWwWIY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+25gPI+KIhbofeXT8Aw4CCCcFflV0i6xJp4j5XA9pU/2g2E3ko
	aVY8vyfIqtDtJnsOE2M9IE418fUQMD6QNOK5CABJ+ifoL4hAfRRBLbNuvQ55L87CzlzM+ziUaHJ
	MlmC4r81Xvyt0BYzdidw4RThF631EyC/W0PHpi449
X-Gm-Gg: AZFdTZemAKW5dwL6deCK1wXg96YSdOV4wtTd0vHnH9GJ8JgMTrIYjK+DHBZfN24c8p0
	+P8dTbbYFfKd7n1+hR8W5j67l/BDjXxrx00Ko7f/LGH84V16Z4IZdYndwIK6MGgW1MLczR2hqzp
	t9GYvoXXKbFsW8q5YDo8KZHC+L12pFIOX7FFBmGX7W1+Qa6PdsbtnFySMsW35bFjxjuTQ9k649/
	j9/q8k5nR3YeeVGFYqL3A1A/H2bgVxpfuArb1cs4ZaShD3tFkQkKoB94sLt0WUxU1DXfZ6Nf/oT
	4dTTM5Ph6K/KsgjVMKFycwG7umPXBy2rvuUuQm5rKdCEJ7+Kpi63V5tc7ekc0G7cLo2eTJX8eS9
	Gq8iz21ZmrIs1afiy4pR+HuqQpwklVVWNlQPHqq8KyLcLJrxBTwa47Y0/2r8=
X-Received: by 2002:a05:600c:6994:b0:4bc:26ab:abc9 with SMTP id
 5b1f17b1804b1-4bc27a12ee3mr75442695e9.19.1797019664950; Fri, 11 Dec 2026
 12:07:44 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com> <20261209183232.2129429-10-bgardon@google.com>
 <axpCEDE0qg3Q4EhS@chrisdown.name>
In-Reply-To: <axpCEDE0qg3Q4EhS@chrisdown.name>
From: Ben Gardon <bgardon@google.com>
Date: Fri, 11 Dec 2026 12:07:33 -0800
X-Gm-Features: Aa3M54ope1H6Ph3h_BmwrJvn3eoeX0J35DxeGHuHWhazBQaklig4WpKJBjYzAQk
Message-ID: <CANgfPd9JqJuBnbGB26rj9SFVDJ45iWsoP-z3mpKDOKnPxk50kg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 09/13] bpf, preload: add systemd-oomd style
 BPF OOM policy source
To: Chris Down <chris@chrisdown.name>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, JP Kobryn <jp.kobryn@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:09=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Hi Ben,
>
> I thought I'd chip in from systemd(-oomd) side. Given the title I get the
> impression there's an attempt to instil some amount of similarity, so I
> thought I'd have a brief look through and go over a few things I saw that
> are a little different :-)

Thank you for taking a look! I added you on my reply to Alexei in the
cover letter too. I was not super familiar with systemd oomd so your
perspective is very helpful.

>
> Ben Gardon writes:
> >+static __u64 oomd_pgscan_delta(__u64 cgid, __u64 pgscan)
> >+{
> >+      __u64 *last =3D bpf_map_lookup_elem(&oomd_pgscan_state, &cgid);
> >+      __u64 delta =3D pgscan;
>
> This is a little different than how systemd-oomd does things. In oomd we
> rank by reclaim over about ~the last second. Here the window is since the
> last relevant OOM. So that has an interesting effect I would imagine, tha=
t
> an idle cgroup with old reclaim history is much more likely to get killed
> first.
>
> I suspect you want instead to have the policy have its own periodic sampl=
e,
> eg. from a bpf_timer.

Good point and you are probably right. This wouldn't be too
complicated to add and just cache in a BPF map. I'll extract the
consideration of reclaim history to a separate patch to make things
simpler.

>
> >+ * Terminate an eligible task in the chosen cgroup. When memory.oom.gro=
up is
> >+ * enabled on chosen (or an ancestor), bpf_oom_kill_process() delegates
> >+ * recursive group termination to the kernel OOM handler; otherwise it
> >+ * terminates an eligible task in the chosen leaf cgroup, retrying up t=
o
>
> Hmm, don't you want oom.group semantics? We also do that on OOMPolicy=3Dk=
ill.

I'm not 100% sure what you mean. We do honor oom.group=3D1, it's just
that the kernel handles it, the same way oom.group is usually handled.
The divergence here from systemd oomd is that if oom.group is 0, we
only terminate a single process versus systemd oomd terminates an
entire leaf cgroup.
Not sure there's an obvious answer as to which is better in this case.

>
> >+ * - user-space-only systemd inputs such as ManagedOOMPreference/xattrs=
 can be
> >+ *   supplied through oomd_policies, keyed by cgroup id;
>
> I suspect like systemd-oomd you will want to only honour these on
> root-owned cgroups, or users can omit their own delegated subtrees.

Good point, I will remedy that!
