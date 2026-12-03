Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321813;
	b=YS0hLdS1NM4PE9pAEfaIvMxyV47AuMy/Gqrxr03r3V3ZR/fUMLExvv4TCqjeXPCHR5oO
	 FvG+uCilgJmgUrtB+dutDQ0Ju61ueFv8yt+6gdK/rXWIDk57aMLRwrjMYVY0D5g0d1B+1
	 JU8DDg57O+ZortHUXmZJUCwuLCHwSFi7EEQQFG5UvEbfEnFIIa3eIcVODMUt1BPTcxKp6
	 QYs7O+qjqut9S0pK9h0CXCrgENx3jn7dg63+aJLlRxUwCZZaxat2twIBIrMpyvOAIxul7
	 yLYqiDdIOF2RHKpBLZVJeORTiRL6EdOTF3XMESQ8uI3u8bqmuPepZBQBcPqmw1Qssow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
	b=F3txQVZtIuyD5h7zCNrCvYO8LyJd5C5tPyMiGVm0ZBNzEMwJK7QDOxAtL5Sas3fNPOvT
	 PaZv9Ot9Vi9fk3CX8Zlv/5U8XNChVcS79/F7CK8RyNbZCBjJ4VPBUkSu46B2U6KOXtqKG
	 VR3cojX+bU4s1o/JbOMLOum736bIpUSKCxyDK8Al4ja7AMIi1L0RQjdG1yaAACvrK7jVL
	 UbXk2tczwFCY7t1dzrbJif/43dFKRBptRyRJjvo2X0LqMVRIIxhVq5bsklltp5gEUQkLf
	 C/k23Xoc6eTTIlH8C/MQuR/XYN2cBkXGkYGGPqi2cNAhAlNlX3TxWn4n4Ej8xjFjcGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mu5edYx4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1845B606A683
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 18:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1845B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mu5edYx4
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so718545e9.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 10:16:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321811; cv=none;
        d=google.com; s=arc-20260327;
        b=nAtfm73tRiI7/snljDuNoUidUKCJUsZsp4dmCJJdcgNIdkaIsL3CGZ1p5I3J5WPqL6
         dWZNM2dpSaeHcWuHERJ2t+AhP9MUkdsPLbK714wkxOJzR5n0qsSsNmPc1rGfUax4N/HV
         2Jf3VlXHJPAI1Or5gd1/ulZEn/J/J+V4x8XkCzFnCrRmq7WEq9DTOBoPorjX6V+AXPpL
         97un/Q7KTxnNGX97hn6X5pytnWGWMTSNkkND3QpIpZOYWFOvXhumw8oKU5rjH3Cmg8OJ
         BhtOoTS+h7l6serSCIsW8gbKndCt1CXKy+WnwOKINVabgLyE2mv3tzbG/8N2/p5Q7JSF
         egRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
        fh=3pKg4C/0WtcL2agQrC0RMfuwEtmUFKkEzGeRZlq96KU=;
        b=V5DTWUkSaUFUWm3gijYotqORrEt41Zf6RMPtCXr/O0DD1TvJOuECNbYQkutuI3H4bP
         7siwfAV4A/JohMSxEkRe4+URNAT0eOp55iW5uXR4OrPqFjlU2itGFMgPMkw3RHjnICW3
         e4T9ChiIm3AoMomyQyNK+gXF4R48yZeeI53GeMSaQU7DBTAT3FUtpgViUn3EJkSUasGY
         dIuAMcA3DNXSMLuek1QHTDqvBD73Yth9fx6ru/GoW3OddXoNopQYZIGwbntdL+heE3OL
         xTENjip+WktR0xPaqdJt1dIdCZzG5/2vJaf3I6HtDQLeh7sOf0AGtOg7yhZH9yYEsyeP
         viFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796321811; x=1796926611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
        b=Mu5edYx4qTdXxMo1wg7b9xqG1rMd+8DGb3Yg7rZod5T6cUH//pMtCM2Z0zP0I5r44h
         Txo2CZk5Q6/gSVbQ7F/n2N/JmPuigYcaotnXmh18nR5nLz3+UIHipGeuEi6/h9a1kKHF
         vcEaMgvdwMwGG7bo0BO2vK0LqQnNwM+gohwesvLs0ZlDZJIXDx+xlsEnFt+rb+YZY5RI
         zn1q8x2hCQohm+cgTNgETuuMNvnyZY+iLMYfALqz+mFBeN3/mJQcTbh3h9dwwcYeQxKr
         UylzEN6Z9qyQMhHOwjikXbOA8OQBnA3vqaQHX2Cwtio45wnB5y1OR7iyGlLLkdw6OBRC
         vA8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321811; x=1796926611;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
        b=B1jeOOBBUx0F3ykR8mOBpHq9rrKOqXq4PCNH8K5EX4c6XPuOPqMyjX3zEcZ/NFsJu+
         PZaZQM9+pXAD9kM+G173jCftAtfJBR38rqPRjE7DSRF5dEh3IaWC4xLTAaNMbiIEgFGv
         cQoV7vXoOSYqj2gsOYPvmfA9u8bnhMnXyhwLfZ3ApDfTycEv/q0sGy7QaPOndiL5KZnT
         7FPK79H0TtdXByPCvoepc32oYOshkFHn+MQVcW5YR+aUg9NsPazCiRosXEetdWo4ctNG
         qu/JgOZK9OZYmWKBorV8o1OgIWiG0H+E0DvjAruOqp0EoqlZVxqecELcQwrvO8Qnghfc
         K/HQ==
X-Forwarded-Encrypted: i=1; AL+hErFCcda+0+5ujcNRy+41SVvJpU8NhXR/vc67UJFXEhLRaO2B2bBdoGy7IaYSEgf4OHN70GU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/s1JzNwixxZTn65CD2zrn2iwczVTTrc0mWtn9UKj8L5rI8Elof
	DuMOVVYoqPCkgexZCt8GOjlt31kNqorLP04+vzVc6yQzecmm6y+4UpMIP3nbcahErfNewFrMVzR
	9Ogu+EZ8JJmxc/fpLeB31n4iXZUKzqzrKUDwTwfyi
X-Gm-Gg: AZFdTZeUjE2HHltIFPnzxopKjJmmMedDYw2Nh/5r/mVAKOyRB/NuV6USZjt3976u3OQ
	9ltodzkM363uL5IX75L3W129IZDeGywPwaSmW0hsnlH+0whSw4V3y1gaSlFRx5fSLg5gNlUWxzv
	4O/t8lNc9quP/wCvNkezULG+TZ78pppw1j7i1+3Awuk+bzF9TwIgxWK5SPs2g8IdG1mZ8dDBwDe
	YPAFeG/CUTDh4YIYvfm0Mx2pgAp1T2C7HrHX4xiyomKqqyScAY+qtxIJogeX2SFzkwQnDG7zLUC
	BPAQCPsAwFmt+vB80+o6uE8uCH+K9Tudq3CsXBWTCnR/fqu/JbJOgV1kDdeH6hBia7SeHDoMOQ4
	5Bvuo+YjW0yiHA2zlLc5EyWIoW+tJoA5DKw9mFP21JXHGwQWDi2ni7XCWWw==
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id
 5b1f17b1804b1-4bb8882445cmr815258585e9.26.1796321810875; Thu, 03 Dec 2026
 10:16:50 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
In-Reply-To: <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Thu, 3 Dec 2026 10:16:39 -0800
X-Gm-Features: Aa3M54o1wFFzoMXia1Cp20jzW-G29nvSCaxuMgXFrqee97T8DlgFtI5IdpJJfDo
Message-ID: <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:24=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 02, 2026 at 01:03 PM Ben Gardon <bgardon@google.com> wrote:
> > - Patch 11: A systemd-oomd style BPF OOM policy example and selftest.
>
> In v3 we agreed on a production ready policy that users can enable
> without clang and kernel sources. Roman agreed in for v4:
> https://lore.kernel.org/bpf/87zf5x1tqx.fsf@linux.dev/
> but this v4 still doesn't have it.

Ah, my apologies, I missed the commitment to the policy being ready to
load without clang or src. If the systemd-oomd example is acceptable
for that purpose, I will figure out how to make it easily loadable.

Otherwise, the first application of the policy we have at Google is
proactively terminating processes at a global free memory watermark,
above the OOM threshold. We use this to prevent low priority batch
jobs from affecting other jobs. If that would be preferable, I can
include that instead of the systemd-oomd implementation and make it
auto-loadable.

Please let me know which you prefer and, if you prefer systemd oomd,
any feedback on it.

>
> On bpf infra side we added support for struct-ops in lskel.
> So there are no blockers to have builtin bpf_oom policy in vmlinux binary
> that just works out of the box.
> The user should be able to load a different one, of course. Ideally signe=
d bpf.
>
> pw-bot: cr
