Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655363;
	b=wA12/3vAq1tGNn5zQmcX25p6xW4cNSJIG5Xq7jk1cS9iT+K0/hiw126Tw0oKqWAzRxpl
	 B0/oApsA8YL2bT3FUp+Rx04jN6OipCFI9UYf3oFPeEHwbrX3sbUpG1sZ4yoN+Dq0d7tX+
	 QP0qM0M9WONVS0P0OFQ/PbAyg3y8aEqBfikh0gr/2LaKMo/YR5BtG1IE14ih6RC+XmMq9
	 erN3iuvhrXXHISRIBczCqI9gNJn94OEamgMud1immmCuO9MXZ6SCF1HXwli73tKj+ZK2U
	 CFNAWmvQ1jF0NXGIxmiLbhepCykIgr1TZ69+7AAsOnozsJdXB6d8wk/r9MTm1iFIlSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
	b=gsuGuydABNiEWESNifQitvuy/yTGH7+nqX8/BUAEqCSXxiHElnGU2LRsyxuDo9rlFQHM
	 H5VUwM5AC6cuaDOuZQsIa4jthrak+RCpamp+G6Hubjmb3IN2AgvqNdqO7YaL5o1/DBc4y
	 UaHlKZNWn5c9FTPdcr/1XIH0+JJh6TupYUIdWajIsaPHbRv3jCiSB/sGu/aQW9Wz85sFx
	 9tWjrgclDOMKWDtH4NOjRPZ8FFg83ZlwxLffxXiMrSrS+g9goyhi7oq1rrlRwDTuS8Eju
	 9bN1wdWTbyWH/0/stInG5L4Ddcx6CPXSK1JTFnB1iSHm8LNqC3DhqabV+peDuE/OjZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MXRVIqed;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D106606A69C
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 14:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D106606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MXRVIqed
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-54492d8a988so433951cf.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 06:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796655361; cv=none;
        d=google.com; s=arc-20260327;
        b=WniaQCyxOh5W7+f5xlGaXnznITArwPZ3NYgHDPqFMfI6zX++p+0fvSHgyrj+QxwlSA
         JIoEwBRB7HiZfB73b8dfzh2WLSw/+araYbqbeJ4Hk+lcmQzrbXMQsdiBn8L4eCYL2MGl
         ZkfwVJiDwn4bBXwjV6JqKfxaW4ZblfLPiALmV84d+KEooY44Fltk43D7I7kexHoKSt8/
         C9W4fckfYy6nBApnyuKDwVvY17OYBnGM5RcO1fgHlHIHMd/+Oi0yoh5Kf8oN7jDVRk4H
         lMJ2jO7WhRJa2WnD72Gz61dpjd5eZPWDiL98vtHtCWPn0yaxNKGI9yOWI4mivDd/itXb
         0uwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        fh=GuQdufmUDDMB5NQQO6Hy4C5l6t6sSUl9Vctcxinw9Y4=;
        b=BYroqmfgF3FCEFdcT+SKdQ7AJbc5R02KZo2NHptDetmEAdngzlnVcFiT2LSs88O67T
         UHs60zE/OKNMwrbZCp04FKOGpb4dL/JvO1+SmVXG83P+lV8bdj8zvUfXWSzPiktHmxMd
         UGDl11q1UGYtGE5jQh3HO/xEf7U9dHPwneBgl3r6eyEHBtXajHN1urA43rMYze3kLjEn
         2kTvXsS1uqaitK1xOaI9kZNmkCVhLGwKDo5xB3MW3Grxfmci3GfFM6/Rorpp57xSeRQ6
         p/b9O7k3fOv9XwvWDd2pHvocC69lNt0KvZFpuqRh5cUN134UH6S0SDxD7zTo8+kK0Aa/
         C83A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796655361; x=1797260161; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        b=MXRVIqedZuqedTvf3hOeIGA5sw582znfjhti+Dz0m27e8fdZNZulBmlt0MNNtDtqd5
         kroQp8C1APPOURmDIuqEjwDJv5oxT6xROWOCzzmhOzvcPk6J7c8GNi1p1daRNMERJt4K
         lmdL8vcdr8mjDSFBn4vEDyv5Re66oVTCJdNsUoq5Nu0okmfJR+b3zHOJ6giwlLXpInj+
         /dqZVx+Upsndfaf20dvBbIIeLiJn4O9wAAM/qPWuEWv32/cvQRqejNey00qs3rYFzHhE
         O1ZmjnX6pTSoz7Om3hgiWWyNcJ0Qch3aPa0Sze9uRwMnfQxLFWnYC45d144irj7yFi3B
         voiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655361; x=1797260161;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        b=Yxchgl6muispJ17SGTWV2C6MiAmQA0hJ+57KV7QLZ2+DKoLhk/QsrXepHvg82VNDt0
         Mjbkq6ENxzm5NxJW6bYf66vLKmWouL6ivPEaCX+6UNqlo8s7BWmIW1Zc4ICxCnIIGx6D
         Mk0Mz2W6IMxOUw71IzoWmkRHNwCtB8jwSmGjCmAFG48+cNy79Tq7mx5S5FPyeNO9aB6I
         7vOn7XGP3H028BZNFGeqt4ozcOpqyF/W7RBdDc2uGWoGVqi38E7QwgDag5l1BkFzV+E1
         mPhm5hRGzK0wZWU/ozfUBQDOo3ITWswPN+eRunlkol6KjAmV+MnGfcSR9XmyN2McfVNi
         P0GA==
X-Forwarded-Encrypted: i=1; AL+hErE3ZBKSMcfU98qZ8GbQYuEF/zRleQ+mbB0srV2F50GpYI07hGN9vJNIcDvH9hAuKmIo7/Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EAHO/3gKpWcm7o8LloHzGFpfLqZdS9izHVHVnvsq/74MoM5NO
	FhsyVnzIALM3Ri8P3ImRKT42P1a3W6ifnIFo/qJotPTOpKdy/RNBajJumn+4D7Bbx6ROHuRw+Vt
	wJujLqw7MtQ18kDUoHlId58KbWa/vsiG522NfdJgS
X-Gm-Gg: AZFdTZeU4XQ81Cx8zgADEMvzkvuWuxP6j1tAgcpbLEKjFlPiBw50WGg8mmPC13qtI6M
	5DMSHq5LWlZ1zH+pskPc5GkKF794l8dJc9DMEJ5OMPvNpVz7A6j5sQjA143xmqHBoBLkYebzMkH
	sH6Q/nR4Rht1ZThfd7sz68eVaxs+JnflEnMrQAmNS/bcKIXuQUBYhuzEAC5I7LvnIb7gr5Lk9Ij
	+RHfgl/vdhm1Is6g+uRKegnHA3UF/ff4aKGnuovDlvq9CJqFNld3vP+L87FMMhkgOgL2zpELsXb
	JoaxmKXI5KxBr3NFKadcii6VfSwnWmcczBqNz1/v08KP4b/NKCmNpbetk1UQgmkbfpmezkBFRZf
	cv07PHJixk9NKQJTYajIHBEMwGKk8kK/nIMbAudJtUos9Zqo4KpWyTVIF14q38Y/UkhQWiXk+
X-Received: by 2002:a05:622a:2512:b0:55e:36f7:edc3 with SMTP id
 d75a77b69052e-55e4879699emr18714411cf.30.1796655360715; Mon, 07 Dec 2026
 06:56:00 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205100518.687948-1-arighi@nvidia.com>
In-Reply-To: <20261205100518.687948-1-arighi@nvidia.com>
From: Vineeth Pillai <vineethrp@google.com>
Date: Mon, 7 Dec 2026 09:55:49 -0500
X-Gm-Features: Aa3M54p_UXV-Vaz7pJjuNAoo_c2ZOuK3gjcQ7NElnwenGr1ep5kDYPXMPDpX1d0
Message-ID: <CA+HDTgT=oVU41n17bZtP0ksB-0e4-tJ6CPm3PqN=qTRLyym=pg@mail.gmail.com>
Subject: Re: [PATCH v4 bpf-next 0/5] bpf: Import external pages into an arena
To: Andrea Righi <arighi@nvidia.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, Josh Don <joshdon@google.com>, 
	Peilin Ye <yepeilin@google.com>, Zhi Wang <zhiw@nvidia.com>, Lee Trager <ltrager@nvidia.com>, 
	Balbir Singh <balbirs@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>, 
	Himadri Chhaya-Shailesh <himadrics@protonmail.com>, NchangRoy <royfru44@gmail.com>, bpf@vger.kernel.org, 
	sched-ext@lists.linux.dev, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrea,

Apologies for the delayed reply to your v2 response [6]. Replying here
on v4 so we don't reopen the v2 thread, and pulling in your v2
questions alongside feedback on v4.

Thanks for adding Patch 3 (bpf_arena_map_ext_pages() /
bpf_arena_unmap_ext_pages()).

From your v2 reply [6]:
> I'd still like to keep the device-dax import as an optional supplier,
> since it works with existing VMMs and lets people experiment with shared
> arenas right now. It may be deprecated in the future in favor of a
> paravirt transport like pvsched/pvshm once that is available. Does that
> sound reasonable?

Yes, that sounds completely reasonable. Keeping bpf_arena_import_dax()
as an optional supplier lets people use shared arenas on stock VMMs
today while pvshm/pvsched matures.

On Sat, Dec 05, 2026 at 11:03:56AM +0100, Andrea Righi wrote:
> The third one is a kernel API, for suppliers that own the pages, such as a
> paravirt transport:
>
>   int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr,
>                               struct page **pages, u32 page_cnt,
>                               void (*release)(struct page **pages,
>                                               u32 page_cnt, void *priv),
>                               void *priv);
>   int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr, void *priv);
>
> The arena calls release() once it no longer maps the pages, whatever the
> reason. bpf_arena_unmap_ext_pages() revokes them synchronously: when it
> returns, BPF programs can no longer access the pages and release() has run.
> release() is called under a mutex of the arena, so it must not take a lock
> that is held across bpf_arena_unmap_ext_pages(). The only user in this series
> is bpf_testmod: the API is meant for transports like pvsched, see the
> discussion on v2 [4][5]. Once one is available, bpf_arena_import_dax() may be
> deprecated in favor of it.

To answer your v2 question: yes, this API and release() model fit our
/dev/pvsched (and future pvshm) detach path well. We can invoke
bpf_arena_unmap_ext_pages() from our sleepable teardown path right
before unpinning the guest pages, without taking any transport lock
inside release().

Two small observations while looking at Patch 3 and Patch 5 (no API
changes needed based on my observation below):

1. Map refcount cycle if a supplier holds bpf_map_inc(map):
   Patch 3's kernel-doc notes "@map: the arena, which the caller holds a
   reference to", and bpf_testmod.c takes bpf_map_inc(map) on map and
   drops it only on explicit unmap (or module exit). For a real
   transport, holding bpf_map_inc(map) across the lifetime of an import
   would prevent map->refcnt from reaching 0 if the BPF scheduler exits
   or reloads while VMs are still attached. So arena_map_destroy()
   and release() would never run and the old arena would stay pinned
   until every VM detaches.

   I am thinking of an option like:
   Without changing the API, a supplier can avoid this by storing a weak
   pointer priv->map protected by a leaf spinlock (never held across
   unmap) plus a completion: release() (which arena_map_destroy() runs
   before freeing the arena) clears priv->map under the spinlock and
   signals the completion, while detach grabs rcu_read_lock() + the
   spinlock, tries bpf_map_inc_not_zero(priv->map), drops both locks,
   and either calls bpf_arena_unmap_ext_pages() + bpf_map_put() or waits
   on the completion if refcnt already hit 0. If you spin a v5, it might
   be worth clarifying this in the kernel-doc and adding an "arena
   destroyed before unmap" case to test_kernel() in Patch 5.

2. @pages array lifetime in Patch 3 kernel-doc:
   arena_map_ext_pages() stores the caller's struct page **pages pointer
   directly (without copying it) and hands it back to release(), so it
   may help to note that the pages array itself (not only the
   underlying struct pages) must remain valid until release().

>  - On x86 and arm64, a BPF program that accesses pages after their release is
>    cancelled, as with any free page of the arena, and sched_ext disables the
>    scheduler. Whoever releases them has to stop the programs from using them
>    and wait for the ones that are running first, e.g. for an RCU grace period.

Good catch documenting this after the bpf-next rebase (in v2 I had
assumed zero-on-fault). This works cleanly for pvshm: on VM detach, the
transport can stop exposing the VM's arena pointer / notify consumers
and wait an RCU grace period (synchronize_rcu()) before calling
bpf_arena_unmap_ext_pages(). Cancelling a consumer that ignores that
contract and dereferences a detached slot seems like the right
behavior.

I haven't had a chance to finish the pvsched/arena PoC yet, but I plan
to build it on top of v4's Patch 3 API and share it early next year.

[6] https://lore.kernel.org/bpf/awIR5y9x9sK8j7dB@gpd4/

Thanks,
Vineeth
