Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797643711;
	b=mT9FWM2SeilniW9fGKqZMiV8HQtqcfNZDVdyaPZUaV4XOI8qTZB7rTo82m7DwY3+8iJH
	 OAOJRkMI4Ii6bfwCyaFluS/KkfrNZvNDY/zkcNQN5Wc2/y+1IWzPhRzbFTCQsA09XjQHu
	 a6hyaHVmV7QsCuQKJ+gvWzxoUPTf8/7YQVaoUOGiVvIAC2zuDaLuH+I3rQitmXUUAU0vX
	 TcqWDhQgO+m5LbeaaG75PyLlg5NC0S1nH2Fb1fzcSfqIMt+U1px9D9NCIwdUq+AlEsGR2
	 hTJfOamcvJjbfRSYOzihIkgEVM2W0W5l77oYt3mlCBZDVyh4JnZ5Yz2Mm0ALkQpaRhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=WbFALKWvfa0WU+aYtdOviyLapI5hB5rudKw7FuUA7Qo=;
	b=X1Wyz7labtGSLyoDmbS93QNImT3MwF9vurL4UjUITFCjD5t6Z6Q9r2Wyhx6DlV2N4xtp
	 t09KRrQ8f00s8B7ia4b2uAgaK06c5H4t/tG+b0wBLk8Rmr64Li0eJemTfz8WUBWev5JkE
	 DXemAmcN4NfFOvAWjTuoAa4kH6g/JliLopoBi9NrTRUEpn52OXqPwK+jmoSkJt6NFKD4p
	 cyclZgXTBjeC8+rAfCZw+wHD2wDSsQ7UMv0MVyAgUlWoeY+227NFnAZvLhQUaH6YduRDF
	 sFgu2Rl8Pc7m8YF/A3f0SNAFrQDVJe7rN6/CKvAp2XeSchyWiiFbQ1kiiWe6h4kv3fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K4f/bVcg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14EA606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 01:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F14EA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4f/bVcg
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04bea9a93so19976545ad.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 17:28:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797643710; cv=none;
        d=google.com; s=arc-20260327;
        b=ATkHtsLhA9lNalfxtc8w7rUJvrcL9jD0vkxjhad11QtMNPgjcS90xSQIFOqYP8ydjb
         zL8PPP9L1ocEfBl8dRR/xwuuKQB8DGPGYcmAge9V0Y/0HioZC0luOt53ux5f7AsbYDga
         VUOM1MfG+rVuw0Zo4KNhfokw3XWnZvlTeapTuz/vDCsMoe3j/8d/iIvvKFhi65MZ+PQI
         EvpLXx/ohuXuKPla1Vx2wmwYANx0l8ZslHoHeLQxJvHSWJzIorpU3HS9kW3Foc/yZpqU
         EX6aF8l0tQN8osPvp6j6/1+cJhFWr9shs1WaewTJ60RUg6ssUMUo25iaegIUHN0Hsx0z
         Df8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WbFALKWvfa0WU+aYtdOviyLapI5hB5rudKw7FuUA7Qo=;
        fh=PGUXtUY0liXzGDjZNY+C2hSMhbCPhxIiZZeRyoUV1FI=;
        b=pXIzUvuu5u17Nbw3UCR/i+NeygFXfDtoO5oeWlfwcWpCCql+JwvkrGUf5JFUb0FXTi
         7N9VdGrMkhElIGl/mOcKQQyN0FSo3xx9g6xaVPbcwhazUVE9X4u33OraLGnUEbylX0tb
         a4Teb3v7d9V+BGtdbQpPnaTNW57A9q1LN5y//TUM2KDT9j88eE4es1Us914Bo5tll+Hl
         O+tAHf7TwBdAeVeCjJoPdoK8btpW4oUgYVkm9dJqW3gMBjPrmMWa6Vdr+71buUJA4RC5
         vwBGwBXbVWSx5mQn2GXbJaV+guYyluC4LuU0pqN50buIXEEhogmfINaE1hgdvq1WJnkJ
         jPkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797643710; x=1798248510; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WbFALKWvfa0WU+aYtdOviyLapI5hB5rudKw7FuUA7Qo=;
        b=K4f/bVcgmV/JzBuErHBRgH71dtkCqWz8JxXmBS4O0rxBDVgMlwJVyi7rpM9GEG2Y8a
         QTL2kaG5NzlGaz1fRpfsnoLB+ypCYOa3xkp0OMobcULzlIi0Jb4o+dFB9oTkhfpWGj94
         ZIjBXa+INaL5E4+IVkbqUtzuWGkPajSHpDBCXUGp61ivtRcnM1DnIZaBymQgf7wzlX6D
         BvcltcKS22MeQ6hBXxYdu0T+ycQgX+EVl137VJ6BkabFCH9A0GWln55c5ceTqfM+8p5W
         3MhnMDMuXR3ds+cGsi2HMrGu7wxf/66ixdPQAOo4FPZq7rjymOchl9HNQSp/Me1cuJjA
         9i2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797643710; x=1798248510;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WbFALKWvfa0WU+aYtdOviyLapI5hB5rudKw7FuUA7Qo=;
        b=0UG65RovBc4sk7BI7NPLwV7sMrihUu/kWRP73zPaxmsf8w088GUaf5PDFoBFLvf89N
         tr0M7MULgzYoWaBIpgaz66aKn3aZhfEo+DlfDp24pb446k+3JUuyO+fnH2t2+FP7ONzF
         OjvF4I1wBLDPMHjpPZTa+T/5eDwx+EpVHHMtgbjrVk9hhr/M28ezo4KB+copyE0mSoxr
         uQneZGbHDY3p8QxSOhdFilKMqk3iXmsER1aZBz8AyIUl7j+i9aWng4urZFt+w78c0Vp2
         0Xu7/YfxZIf2vT6qYIff/LPHrGNfv1eu5ynaxp1gLpY8zQ/9U/TicJ8Qn6FO8LAcJjh7
         I1nw==
X-Forwarded-Encrypted: i=1; AL+hErGpDWx0H5+EK5e7ZI9an9+Y2vvK+OShsQhT6w/2e0Qix2yC0PKO+waatGsjZIE5ZDjBP3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6w/l6KHAf2RIS6PEHiCd33ycK7ubOjMlOZvmdnf0LABZwEWXT
	tGquoQMiSUHvK+Lub8XYhA5EMeO0slBf1lEZahDVabsCZ1Z8XbAIXgnJCBS9wDQy3e3WrXrjnc2
	yrdGFsR6HwnnjbvZzK0lSBzgsoSyv1m8=
X-Gm-Gg: AZFdTZcuesGNUSjuOuhXAQOgAlO0/wHP0sTvJTccRxTGPpfGAYG5GO3yBNHk7TXt2fw
	L2KhvlOOF/2znTodsgvymX5j9vUMNufDyPBchF0tN8j5gKAfanE6Gwrn0k3+qLuENP7e1Hor79D
	B+JPY6YclP1xKNJi+fCudIFsNqeIa5BTEY44s7+ZdvF8wKpnTP2FiG29uNPGikA5uNz6w8eFJfb
	Bxd0/IUuKrkM1rb2riIN/rFpgIcA94G/9hJJ4vb+0mfbAoKFxL6+ga3XHuPbO4hCL5fh3TLkzQ2
	ahZs3KJfCkBG0c3M3kLvyfrozQEilkaSsAfBCAuSbuMygoZHDlVVjThxJ+77WDvo3hKPDV0pK3S
	tpfk6DgSjYO8vNtKZL/kNujT4t4lgtwFYroLrw5TN1Lj9PLQX1P3jQ8EtU+CQpcYOYh9bXwgE4j
	/3R530wYnfcgUyIQ==
X-Received: by 2002:a17:903:1b44:b0:2e9:6333:fbb8 with SMTP id
 d9443c01a7336-2f58cfc84ccmr1967085ad.12.1797643710223; Fri, 18 Dec 2026
 17:28:30 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216200145.99303-1-alizademhdi@gmail.com> <20261216200145.99303-3-alizademhdi@gmail.com>
 <6385bf21-cc24-413a-86d5-217580ec8144@linux.dev>
In-Reply-To: <6385bf21-cc24-413a-86d5-217580ec8144@linux.dev>
From: Mahdi Alizadeh <alizademhdi@gmail.com>
Date: Fri, 18 Dec 2026 17:27:54 -0800
X-Gm-Features: Aa3M54qN4QtZ4c2GAuVXk9gXunV-eRaqxN-0cKEqk9az2xnGsuaRkEi8sWVOOwc
Message-ID: <CANes_h+4pHW2pZxe03CLntVjqhFHaC4x2QoycBz0Jhi9UbSNsw@mail.gmail.com>
Subject: Re: [PATCH 2/2] tools/sched_ext: scx_flatcg: Free the stashed
 cgv_node on cgroup exit
To: Tao Cui <cui.tao@linux.dev>
Cc: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Justin Suess <utilityemal77@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Alexei Starovoitov <ast@kernel.org>, Josh Don <joshdon@google.com>, 
	Barret Rhoden <brho@google.com>, Hao Luo <haoluo@google.com>, sched-ext@lists.linux.dev, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tao,

> What prevents try_pick_next_cgroup() from putting the old node back
> after fcg_cgroup_init() has installed the new one?
>
> If the stash element has already been reused by another cgroup, the
> xchg would replace the new node with the old one and still hit the
> "unexpected !NULL cgv_node stash" error.
>
> I checked that disabling the CPU controller succeeds while flatcg is
> running, so the cgroup itself can still be around when
> fcg_cgroup_exit() runs.
>
> I haven't reproduced this race, though, and it appears to predate
> the patch. Am I missing some synchronization that rules it out?

You're right, nothing rules it out. cgv_node_stash is preallocated, so
a deleted element goes straight back onto the free list, and the next
bpf_map_update_elem() can hand it to another cgroup while
try_pick_next_cgroup() still holds the pointer it looked up. The
fcg_cgroup_init() change only covers the order where the dispatcher's
xchg comes first. If fcg_cgroup_init() installs its node first, the
dispatcher gets that node back and flatcg stops with "unexpected !NULL
cgv_node stash" in try_pick_next_cgroup(), as you describe.

The window is narrow. The dispatcher has to find the cgroup's DSQ still
there and empty (once fcg_cgroup_exit() has destroyed it,
scx_bpf_dsq_nr_queued() returns -ENOENT and the node goes back on the
tree instead), and then stall until another CPU has run
fcg_cgroup_init() up to its xchg on the recycled element. It also
predates this patch: before a3a81d247651 the element was recycled the
same way, only with the node freed first.

In v2 I'll fix the commit message so that it doesn't claim more than
the patch does, and add a comment at the xchg in try_pick_next_cgroup()
about the remaining race. Closing it would mean keeping the node
somewhere that can't be handed to another cgroup, for example in the
cgroup's local storage instead of a hash map. I can look into that as a
follow-up if it's wanted, but since flatcg is an example scheduler, a
comment may be enough.

> I also tested the mkdir/rmdir reproducer with empty cgroups. Stock
> flatcg exited within seconds. With the series applied, it was still
> running after 1200 cycles.

Thanks for testing it, and for the review.
Mahdi
