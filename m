Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528423;
	b=eOlyjrj4/eVNt6jFe1gLfcNZspQM2RFlek3FKeQq3ZFsdFPda4cb5UYQCj4od0KJvoII
	 C+ffcbdOxqJ8llAn3PLPlyH1+B56ZgGJqb1+eCcqkWJ+v7+pQnWf/UtXSzpniQBQIVU4d
	 Pc8Kq/PkcBSm+n2a5VLfDaiNX8iASJWD0vC+QPCM2afTfP6T4eSs/47Q3/Oyi8VpiBY/w
	 6VGFydUyElPDw//kIApvSj3sKyj4G+BNQjhvNR4kCR859MnzeMPbzVsEF3N4Lp/N7Dm+d
	 nJqvtQFLHaK+gFmGI/jY+STEzv5P5w7evBzbkFURqd3E5tOENmsdPdaFzSvASKzGm+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XgmxPCOzewGpT7ItDm3RKM7ahYpwaTpe89KRsUZ3CvA=;
	b=3g6G9yHyYQBhqsNNRqyRtIX6sQSwIwHvbA0vXCe5SGSEOAl/brMW6dgX8Vr0EQwIxUV+
	 gwEshd0gYlct7ColXZrPfKUHF8xcIR6a7WclcjpfBRKNpM/Ejd/Q78v1uWRtMgBEAXkga
	 Bxw+tpi7TVIZAQ32X8nqfbSIapapyRRRba93m700n3+lQXh8WYl90ypCO98KyNLM6wgBX
	 kw042nZGK8yhnY/YNR5roFyzAM8R7DPmpCSpXc7THOmHmXljYpS9t9+E4cIVKcIo5kFVB
	 1WaHmvQ8WtaQRN8LQdDZRht+EQ67cIhNc74SNbH3ru7ErVUGrZD4TBKam2O3xVKP+/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qInL4GKv;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B17606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B17606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qInL4GKv
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b098d8ce5so66099585a.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528422; x=1798133222; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XgmxPCOzewGpT7ItDm3RKM7ahYpwaTpe89KRsUZ3CvA=;
        b=qInL4GKvXqZxxVU0rQ+nqTgPjRsAE5zIYWP19dvA5l3DDdb3wfrlHaNh1C2BugzcEa
         Tq1tkWKEOWEUhcdBy3yi6YuJa3/exCb+ijja3cFDmKunSJYE/zr8BEKniVYQ+ACO4258
         oNxjdCGXSq5mh2k2jgPHgHV9q2dK7R56EMjjqKLDLW6jD50h8QnTL1+L5iYlujbCQcvi
         GptrEbhyrLy7xdqWG9O4rya85RFOTVu3+9NBnwki5gNk/tstETdgBKlKoi8N2j6MlQKV
         JcaW8wZ2+Iam3En2+LOln22sKysQDY2hiGE98rCxPrB622My1oSUsz9xNXu0hTPb9kQ5
         P0Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528422; x=1798133222;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XgmxPCOzewGpT7ItDm3RKM7ahYpwaTpe89KRsUZ3CvA=;
        b=q730480zaDgYYA4PhmKEvttIbpR6UuhHxs3s4mjk59+QuXaEQlJvi0sH3j+5pCHujn
         vpvmK+ZJhSvWMCffbwXekzHI2iTCtWzLONXN7tgKYpiqIvVd8aSC9ObFVuJvoHoFk3o/
         mf6jZtaiYqY+HC2qOHLdvZBVL5iHdXjWcIA42ffxZ+09t5qqusIB82AGf/g6nC7elpe1
         V7rkvl2MKFb99QNyl+nzAJDjMfNiCgn6PBGo1FA1bnXiPqJWWKDv8heGcSoteAFNYr4U
         AbUJC7PWswgAqr9sP52c+RW4zZgtlWHX+IxBu1QW/QCAOP4pCMlw2d4qA40hAtsdZmRB
         7l7A==
X-Forwarded-Encrypted: i=1; AL+hErHmGp6bKAnEU1SIQ8JPv716zlFvJK3vwjHmOdnjciW9phwvhhFgHA+06Ptsgta6KUA1nc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUXVv3zutFwuipfqtL4ghgPGQuW+dquNQZv/Mz1MzlyR1oEMXB
	dMSM2qvCi3MA0B1P+z9pllQ3BKETm/0ftmUQOgPChbgpCekPauMPV/fiNM+e9+PurYY=
X-Gm-Gg: AZFdTZf+4tptQUioLIz+IgMmqthh6DHv94SmFojzZx59cm9hgsQakizFWxlcY+zVUWl
	Eg6gBEZDhn9DF9oiyepoQujD/zdqCN9GtCAA51W0pjRWVUHVuvyYJZJl0OgckaDagX7X0xPWhGD
	cgn1H1l1wqinJg1x1IoUOWA4EiOujRXdlb2kv4BCsXjkMI7Y0eD83mJ5vDcWBUMLExMvMATUWcp
	GlbUCBpuA+iQnsv/MqmJaiQoJOuKsbC8JfmUBD599N8Tzt6NG/YKO/Bbn7j61yc97erxU6XXedZ
	fOhaVsh3thuv1DWF87L1LQk4kExsuTgTaORXwAI9B3KG8Rlzd5ig9UvwCgI6mf+5BRItnTKxYgt
	F3kqt6j0nWGu26rDD3Wlv9aA2a+RAx9U9xdxFhtwrFt2B8la7UalTCj+ykSzolbmn/44+ctzBin
	fOkj0hCrrDaifC+cqQaE8YM2n8EoKEQtK5WIOj3IOprMMWLq9U9j/IFZdkfxBly4joeMsVag2Zf
	owmK01ebk6uIwesXQXvdWtpbI8wuhlXxT6WwIk6KGqHxtxTy8y+JX2/Jz+xepfy9h8swOB9itna
	ezM2L0vRKe/uX9uuCJH+uQExJN4fGPyZWLm8FYkk1Q==
X-Received: by 2002:a05:620a:2ad8:b0:94d:b3e2:e312 with SMTP id af79cd13be357-94f123e2c8amr365794085a.60.1797528421628;
        Thu, 17 Dec 2026 09:27:01 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:45::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f5f8sm457372785a.1.2026.12.17.09.27.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:27:01 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Subject: [PATCH bpf-next v2 0/6] bpf: tcp: Prefetch sk storage before TCP
 transmit
Date: Thu, 17 Dec 2026 09:26:43 -0800
Message-Id: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFMbJGsC/23NQQ6DIBCF4auQWUsDU6mtK+/RGAM6KGkUA8TYG
 O/eyLrrP+97B0QKjiLU7IBAm4vOL1AzLBj0k15G4m6AmgEKfEh5Fzx+uph80CN1ayBLqZ+4qhR
 Vg0WU1QsKBldwe1bfYFbLF9oTtAWDyV3jb77bZO5ZRlH+lTfJBSet0JryaRSaZqakb72foT3P8
 wcbojx0vwAAAA==
X-Change-ID: 20261130-sk_storage_prefetch-575e7df22179
To: Alexei Starovoitov <ast@kernel.org>, 
 Andrii Nakryiko <andrii@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, daniel@iogearbox.net, 
 kernel-team@meta.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>, bpf@vger.kernel.org, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797528419; l=7151;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=tzgG8nFbVzvmpimuPaNKyWQEdi+xP8q+bBmyHtqerBk=;
 b=pW5GxsINrkieoFomTtb+mpRLJBYdFkdp+86M+twwxwFGSW4w2Te8+xALfdl1/tqcEtl8zl1Mv
 2USeDAfH37yAHP/vjEktKwvjXhpZd48SyNAMMhMOZxDKSQOR/+PKhne
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

An egress program that looks up the sk storage of a cold socket waits
for two cache misses in a row. The first miss is on cache[] of the
storage, and the second miss is on the element. A lookup of a value
that the socket does not have is worse: it walks the whole list of the
storage, with one miss for each element. With many connections, these
misses are a large part of the program cost.

This series replaces the BPF_F_INLINE_VALUE series [1] with the design
that Alexei proposed [2], [3]:
- Patch 1 makes a NULL cache[] slot mean that the storage has no value
  for the slot, so that a lookup of an absent value stops at the first
  load [3]. This patch is generic: task, inode and cgroup storage get
  it too. Patch 2 tests maps that share slots.
- Patch 3 moves sk_bpf_storage to the sock_read_tx group of struct
  sock, so that the hooks read it from a cache line that the transmit
  path uses already.
- Patch 4 prefetches cache[] when sendmsg starts and when a transmit
  starts, because TCP knows the socket before the egress programs run.
- Patch 5 learns on each CPU which cache[] slots the programs look up,
  and prefetches the elements of these slots just before
  ->queue_xmit(). Patch 6 tests the hooks under traffic.
Patches 1-2 do not need patches 3-6. There is no UAPI change and no new
limit.

Changes from the prototype in [2]:
- A work item changes the static key from a count of the maps. Map
  create can run, and map free always runs, with migration disabled,
  and a change of a static key takes cpus_read_lock(). This can
  deadlock with a CPU offline: the key code of the prototype hung in a
  CPU hotplug and light skeleton stress test.
- Only bpf_sk_storage_get() marks a slot, for any socket. The prototype
  marked the lookups of the last socket that sent on the CPU.
- One mask of marked slots, cleared after 256 transmits that find a
  mark. The prototype kept a second mask with the slots of the last
  round.
- The cache[] prefetch runs only on a CPU that has a marked slot.
- The sendmsg prefetch is in tcp_sendmsg_locked(), so that kTLS,
  sockmap and espintcp get it too.
- this_cpu operations, because the hooks can run in preemptible process
  context.

Limits:
- Patches 4-5 cover only TCP transmit and sk storage. The lookups of
  all programs mark slots, so a map that only ingress or sock_ops
  programs use also gets a prefetch on each transmit.
- The static key is on while any sk storage map exists. While a CPU has
  a hot slot, each transmit on that CPU loads sk->sk_bpf_storage, from a
  cache line that the transmit path reads anyway (patch 3). A gate for
  each socket can come later, if a workload needs it.
- With more than 16 maps, maps share cache[] slots, and a lookup of an
  absent value in a shared slot can still walk the list.

On x86-64, clang emits no instruction for prefetch(), because the
kernel builds with -mno-sse [4], [5]. Thus the hooks use prefetchw(),
as Alexei asked [6]. prefetchw() requests the line for write, so it
can take a line from another CPU that reads the same storage. When
clang emits prefetch() on x86-64, a follow-up can change the hooks to
prefetch().

Results on a production-like benchmark, where 3 tc egress programs
look up sk storage. The table shows cycles for each transmitted packet:

                                      base    change
  sk storage lookups                   499    -418 (-84%)
  tc egress programs (with lookups)   1273    -521 (-41%)
  bpf_sk_storage_prefetch_hot()          0     +35

Results on a synthetic benchmark: AMD Zen 5 KVM guest, 4 server vCPUs,
IPv6 over veth, 131072 connections, 9 sk storage maps for each socket,
bpf-next 2bf3351c5f89. 2 tc egress programs do 2 sk storage lookups on
each packet. The change of the time in each lookup against base, from
perf profiles, mean of 3 runs:

                                  lookup 1    lookup 2
  both values present              -95.7%      -93.7%
  lookup 2 finds no value          -96.4%      -99.5%

With patch 1 alone, the lookup that finds no value takes 98.7% less
time, and the other lookups change by less than 4%. The local storage
benchmarks in selftests show no change larger than the noise between
runs.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>

[1] https://lore.kernel.org/bpf/20261123-sls_f1-v2-0-76474de9b052@meta.com/
[2] https://lore.kernel.org/bpf/DN8A36W906WG.1BTUYRC2FIIR@gmail.com/
[3] https://lore.kernel.org/bpf/DN92BUAQMX7H.3NKLFY0FRORT7@gmail.com/
[4] https://lore.kernel.org/all/20261103060658.696994-1-martin.ankerl@gmail.com/
[5] https://github.com/llvm/llvm-project/pull/248194
[6] https://lore.kernel.org/bpf/DNAPOYTT6B0G.2RZJJ80T3HFKU@gmail.com/

To: Alexei Starovoitov <ast@kernel.org>
To: Andrii Nakryiko <andrii@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Jakub Kicinski <kuba@kernel.org>
To: Neal Cardwell <ncardwell@google.com>
Cc: bpf@vger.kernel.org
Cc: netdev@vger.kernel.org

Changes in v2:
- New patch 3: move sk_bpf_storage to the sock_read_tx group, so that
  the transmit path does not read it from a cold cache line (Sashiko).
- Patch 5: prefetch the second cache line of cache[] only when a marked
  slot is in it (Sashiko).
- Patch 5: read the marks before the transmit counter, so that a
  transmit with no mark makes no write. Thus the marks are cleared
  after 256 transmits that find a mark (Sashiko).
- Patch 5: write a mark only when it is not set (Sashiko).
- Patch 6: delete at least once in churn(), so that a slow main thread
  does not fail the test (Sashiko).
- Link to v1: https://patch.msgid.link/20261204-sk_storage_prefetch-v1-0-ea52fb48b52b@meta.com

---
Mykyta Yatsenko (6):
      bpf: Make a NULL cache slot mean that local storage has no value
      selftests/bpf: Test sk storage maps that share cache slots
      net: Move sk_bpf_storage to the sock_read_tx group
      bpf: tcp: Prefetch sk storage cache[] before TCP transmit
      bpf: tcp: Prefetch values of hot sk storage maps before transmit
      selftests/bpf: Test sk storage lookups during TCP transmit

 include/linux/bpf_local_storage.h                  |  14 +-
 include/net/bpf_sk_storage.h                       |  61 ++++++++
 include/net/sock.h                                 |   6 +-
 kernel/bpf/bpf_local_storage.c                     |  23 +++-
 net/core/bpf_sk_storage.c                          |  71 +++++++++-
 net/core/sock.c                                    |   3 +
 net/ipv4/tcp.c                                     |   2 +
 net/ipv4/tcp_output.c                              |   3 +
 .../bpf/prog_tests/sk_storage_shared_slots.c       |  57 ++++++++
 .../selftests/bpf/prog_tests/sk_storage_xmit.c     | 153 +++++++++++++++++++++
 .../testing/selftests/bpf/progs/sk_storage_xmit.c  |  46 +++++++
 11 files changed, 431 insertions(+), 8 deletions(-)
---
base-commit: a003b9ddae7d517d52279bb0ccec45a986b618ed
change-id: 20261130-sk_storage_prefetch-575e7df22179

Best regards,
--  
Mykyta Yatsenko <yatsenko@meta.com>

