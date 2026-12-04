Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796420294;
	b=CYHLZmtjtZSQ2/WTw0oRm+ym65ujE2XXfAlbZbhWmr2eb/n1TVAP/XsBnEWvmZTxlFn5
	 weSioXVp4YWeYS+uV4BriCcF1gLC7PGnP/R4939k54OD3wr6G4zidbcQ8ROt8QU+bg/mT
	 IhFVYfxEuGasDmDSAI08jM5LVyivIVCEXLyuK5gKyVFyzUtQ6EmtkJ/EIPPYqXN7jKnCn
	 XtUIldcpU2RhOgMMhrMFgvSj8XQcVZsdllJs/jYsufAzA0TYsN3/XQOD5ID1NwPkXgjVT
	 6dCGEzz0WSLQbFr+EBttD1hJV+YlNIEb7X8wCVmMOJ1uu/5zNaGs9iEcvMjLo/J39Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ompTYqGYwwHRjYBuavRYn1duSN6r2vKLUiS+wFW6vuc=;
	b=1TUQxk+sXvjCsPVEIKS7F/E+vx9LsBVJZrgmWpp7+9o1Gee0mWpXViM9wxPv9TseHSVi
	 1qY0TjTjS4J6CaLdAwamtr/YTs4xjMoevjLAtboA0FnekqvVL0umB5lzFRlVNtd1lCvZE
	 OQ3QMHGKtxyQ9R6SVeh7U3NvNQQZxPxqlviAWhOH25tKNlggvS0fTIXRsTOKGsbltp+Da
	 9ujgiAo8iyDzCUOkyXu1TttYFlgVbSeF1QGkSAI9rwqR5Azh6KWyi4CXTvyUKXK7gCDVs
	 Y5GOaYS2B+Sd9rxXuMo1MvG8tEzvEDbTN/JS0N+MnDRh9pznNFn58YvKMNBarYv+31Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUuYdzwz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271B2606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 21:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 271B2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUuYdzwz
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so12046185e9.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 13:38:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796420293; cv=none;
        d=google.com; s=arc-20260327;
        b=PEOy4etgKhs35lQv+4Fut2ANKP7wUjmly1xDjjSpVDCk+3EeZBJADa/YfqCRW34aVv
         ErblfI0jhVg0qIgLdFyq1IMN6XTgLtWfMKo918uQknoKCnVSqp0jFCyRyfYN8r4l5cwr
         GXGYBiRQ1UGxTcjY2+AEKzxamwjoAXiGPa4shaRi83BEJGYL3edzDeulZk8Kg521e9LR
         +Ky2zO9d85f+qNiqA8XruAmJRYDNLuWNHgxT8WweSp9JrNyB4gFuF+BaYI7/ykO0ApNR
         KBKCfn+ujK1BghatSCF+WVnBssUESFR54xr9rL8VGoEXuNt+p4AZR4bp4DbRPh8H6w6I
         jgVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ompTYqGYwwHRjYBuavRYn1duSN6r2vKLUiS+wFW6vuc=;
        fh=lZntEtKbfM3fuzuBJDrYJZWuXmxgjwfIF77rvmOhujw=;
        b=pxist15ULgd9arcOKEIh7L4JUU/98Vwm28iG4Vx9kF+L7fWibbOszxgBl0EUZKW58/
         aiKCfFCJZQdo9o7YGMtvUMzIQgbXJWWo7jOhy2fqyMhyQbT1gIXTDqhdw5g/e4Aw+2XD
         AjaS8gunXIo8mV3jNvQkzLr1GTeOK3PflkKmbGfm8DOZzwHtnYK5flcDpwhiO98sAHe1
         dad9oocObPa5yuP6M0VMPpcHBwjq+238TVFSRDQCYtFDEjrfeTyH9OBpEZDGXCgtkRi8
         ryShKCmV2iSyou6LgZgx5Mdge3WGX1QsZ2nI7R7tmXEUnz3DDvFCQKn9JLXliOdYwOFc
         21Uw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796420293; x=1797025093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ompTYqGYwwHRjYBuavRYn1duSN6r2vKLUiS+wFW6vuc=;
        b=KUuYdzwzvDdasYpACxK5ICQM2h6kCVGFrOUF0WkF4y/0k9ewl+ID2MKv3GhUEsGKV6
         j3U+RvVjtaRI1TxK2/R2tVgVxFCbvVaucGjUiFnl4t34boSzGKN5fV3ZndBQ4k1sEoli
         sn+S1H866t9d724VZ0DKgTG9oiLbY8uI6i9D7fyY/WtG6oM0awGYstQf+M0lFNcK8snp
         LVsuFLBUwVT50SYY7s91huHnv6OhjXlHMsZeO3GNAzOcdhz23M0n7sNWgUXiGiGXBklO
         xerFAM/0Qji+VzAysIrxW51Df4yIrYe40bUDkrdKqVUmC77VYmGxPU8FgAP/L0xl1zhH
         titA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420293; x=1797025093;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ompTYqGYwwHRjYBuavRYn1duSN6r2vKLUiS+wFW6vuc=;
        b=BtVqcULhxJBGhEa3EHtVwa02QMJJgAyZkRwrGuRqmAy6blsitwV9/5N0VV4iO5ueFK
         VBY1BwTtOhqKge6M667Fdlpcsg/Oz94gFEFFpRQRizEfrT+cBZ95QKLL7wT4mOr9skWc
         S02252YbrsWQZodLcBSB8cn98eC+4D6RFenkwgyADa6blnKtEeUNt++IIrZNZqLZZ3xx
         HgCBn1ra/7X9CjjrGOa4s9I0W90uGVRbJSp67A0QQizZgmnuREhZBgRQg1xoCTPzcdXO
         M7jQlOOF/Ls3gfEu0/9bbA5afrykV4TVCNR24G8jmzOLHhGIkGxH9i7/GMQrLkSIozyl
         Fj7g==
X-Gm-Message-State: APuU4Z+CqRW2GDuqa2ealr2qTe5oHsQ67DIvo2ZvyRPsn6GguP28Wsx0
	vtwttrpujXv3nhBCAvcZ4I4wRTn2x/76rgfFKX3POhe3q1NTlhg5N82fRwrrMKNxXUfPwa5Y4rq
	kJvYf2KGDIvn+HOj/r/A7gl0FCgxLBJQ=
X-Gm-Gg: AZFdTZfv46mX0XYpRcmYLkcp3wABBaTmXVYYMu3uOu2ZTmAUFYeLWT6lCoNItekFvz4
	AP69e346Wn4BvKp0oyfcvKQ9DE4LxKcnN/8C6O0IZO+3th5n8kgWbFFn3y5iK1dYLCK50jlh6Fk
	PkrnYDMmK4BifnM70Z+sQjZsuD8vbPc9iipDdzU9JbKr/7fthzQMLWMGQpriIgaQE5cZyVej+lJ
	BQXVZwDnXmPi1g1rF6fH7Nfo3rlRFGwGMTuWVl14INGbNN88hZy585KzJ33YIBiLGtyF/1Vc7AX
	CJk5X/2XIC86VpYulH8Ww+Uvn2ZSue+KDAJIbg+6Iad/5qhfP+4RnrA+v0Ny9490mrI8VK6as8f
	mDHZdlQn5Dpg7gddwmoNYjwUf9PC/gQFTGpOQgVx0caqI6Boz/RRpH0Fe3zfTgr7e5SH3MF6TIf
	YpOfbIwfNrI0RAeRGiIYylVRVCjH/Q0293Qg==
X-Received: by 2002:a05:600c:c08b:b0:4bb:7033:de79 with SMTP id
 5b1f17b1804b1-4bbeb8d11b9mr41995615e9.35.1796420292606; Fri, 04 Dec 2026
 13:38:12 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-sk_storage_prefetch-v1-0-ea52fb48b52b@meta.com>
In-Reply-To: <20261204-sk_storage_prefetch-v1-0-ea52fb48b52b@meta.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 4 Dec 2026 14:38:00 -0700
X-Gm-Features: Aa3M54oBYYc0lgqhWO-ALIxRkRDxiUf4CUDCfIkWCjnPwWU7L7NUadW0c4DoXfM
Message-ID: <CAEf4BzaG8o4hvaJ56gXD7F18nTVbsqxBmnDKWJxhXq4VSHBiYA@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/5] bpf: tcp: Prefetch sk storage before TCP transmit
To: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
	daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com, 
	memxor@gmail.com, Mykyta Yatsenko <yatsenko@meta.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 12:04=E2=80=AFPM Mykyta Yatsenko
<mykyta.yatsenko5@gmail.com> wrote:
>
> An egress program that looks up the sk storage of a cold socket waits
> for two cache misses in a row. The first miss is on cache[] of the
> storage, and the second miss is on the element. A lookup of a value
> that the socket does not have is worse: it walks the whole list of the
> storage, with one miss for each element. With many connections, these
> misses are a large part of the program cost.
>
> This series replaces the BPF_F_INLINE_VALUE series [1] with the design
> that Alexei proposed [2], [3]:
> - Patch 1 makes a NULL cache[] slot mean that the storage has no value
>   for the slot, so that a lookup of an absent value stops at the first
>   load [3]. This patch is generic: task, inode and cgroup storage get
>   it too. Patch 2 tests maps that share slots.
> - Patch 3 prefetches cache[] when sendmsg starts and when a transmit
>   starts, because TCP knows the socket before the egress programs run.
> - Patch 4 learns on each CPU which cache[] slots the programs look up,
>   and prefetches the elements of these slots just before
>   ->queue_xmit(). Patch 5 tests the hooks under traffic.
> Patches 1-2 do not need patches 3-5. There is no UAPI change and no new
> limit.
>
> Changes from the prototype in [2]:
> - A work item changes the static key from a count of the maps. Map
>   create can run, and map free always runs, with migration disabled,
>   and a change of a static key takes cpus_read_lock(). This can
>   deadlock with a CPU offline: the key code of the prototype hung in a
>   CPU hotplug and light skeleton stress test.
> - Only bpf_sk_storage_get() marks a slot, for any socket. The prototype
>   marked the lookups of the last socket that sent on the CPU.
> - One mask of marked slots, cleared every 256 transmits. The prototype
>   kept a second mask with the slots of the last round.
> - The cache[] prefetch runs only on a CPU that has a marked slot.
> - The sendmsg prefetch is in tcp_sendmsg_locked(), so that kTLS,
>   sockmap and espintcp get it too.
> - this_cpu operations, because the hooks can run in preemptible process
>   context.
>
> Limits:
> - Patches 3-4 cover only TCP transmit and sk storage. The lookups of
>   all programs mark slots, so a map that only ingress or sock_ops
>   programs use also gets a prefetch on each transmit.
> - The static key is on while any sk storage map exists. While a CPU has
>   a hot slot, each transmit on that CPU loads sk->sk_bpf_storage. A
>   gate for each socket can come later, if a workload needs it.
> - With more than 16 maps, maps share cache[] slots, and a lookup of an
>   absent value in a shared slot can still walk the list.
>
> On x86-64, clang emits no instruction for prefetch(), because the
> kernel builds with -mno-sse [4], [5]. Thus the hooks use prefetchw().
>
> Results: AMD Zen 5 KVM guest, 4 server vCPUs, IPv6 over veth, 131072
> connections, 9 sk storage maps for each socket, bpf-next 2bf3351c5f89.
> 2 tc egress programs do 2 sk storage lookups on each packet. The change
> of the time in each lookup against base, from perf profiles, mean of 3
> runs:
>
>                                   lookup 1    lookup 2
>   both values present              -95.7%      -93.7%
>   lookup 2 finds no value          -96.4%      -99.5%

So just for awareness, we internally are testing a BPF-only
alternative that implements open-addressing hashmap for
"anything"-local storage (with fallback to socket/task/whatever local
storage if we run out of free slots or the number of collisions is too
high). We are still testing on real production workloads, but
preliminary results show 30% improvement in CPU cycles per BPF program
invocation.

I think it would be useful to try to test this approach and compare
performance *on real application*, not an artificial benchmark, so we
can make an informed decision on how helpful this is.

Kumar is working on this with internal customers, I think we can try
to build a custom kernel with these changes and evaluate them as well
some time next week.


>
> With patch 1 alone, the lookup that finds no value takes 98.7% less
> time, and the other lookups change by less than 4%. The local storage
> benchmarks in selftests show no change larger than the noise between
> runs.
>
> Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
>
> [1] https://lore.kernel.org/bpf/20261123-sls_f1-v2-0-76474de9b052@meta.co=
m/
> [2] https://lore.kernel.org/bpf/DN8A36W906WG.1BTUYRC2FIIR@gmail.com/
> [3] https://lore.kernel.org/bpf/DN92BUAQMX7H.3NKLFY0FRORT7@gmail.com/
> [4] https://lore.kernel.org/all/20261103060658.696994-1-martin.ankerl@gma=
il.com/
> [5] https://github.com/llvm/llvm-project/pull/248194
> [6] https://lore.kernel.org/bpf/DNAPOYTT6B0G.2RZJJ80T3HFKU@gmail.com/
>
> ---
> Mykyta Yatsenko (5):
>       bpf: Make a NULL cache slot mean that local storage has no value
>       selftests/bpf: Test sk storage maps that share cache slots
>       bpf: tcp: Prefetch sk storage cache[] before TCP transmit
>       bpf: tcp: Prefetch values of hot sk storage maps before transmit
>       selftests/bpf: Test sk storage lookups during TCP transmit
>
>  include/linux/bpf_local_storage.h                  |  14 +-
>  include/net/bpf_sk_storage.h                       |  53 +++++++
>  kernel/bpf/bpf_local_storage.c                     |  23 +++-
>  net/core/bpf_sk_storage.c                          |  69 +++++++++-
>  net/ipv4/tcp.c                                     |   2 +
>  net/ipv4/tcp_output.c                              |   3 +
>  .../bpf/prog_tests/sk_storage_shared_slots.c       |  57 ++++++++
>  .../selftests/bpf/prog_tests/sk_storage_xmit.c     | 153 +++++++++++++++=
++++++
>  .../testing/selftests/bpf/progs/sk_storage_xmit.c  |  46 +++++++
>  9 files changed, 415 insertions(+), 5 deletions(-)
> ---
> base-commit: 94299e4ad749bd5b361498b97b59f326bedac6fe
> change-id: 20261130-sk_storage_prefetch-575e7df22179
>
> Best regards,
> --
> Mykyta Yatsenko <yatsenko@meta.com>
>
