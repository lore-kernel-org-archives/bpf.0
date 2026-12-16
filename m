Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451317;
	b=UXNb4c1bRG9oZSfQoeWWmLqv4I6Dq6v38Y3lkCABlxWT7Q4+VOvqNDnPEUGkBwUgKudZ
	 55g6E6EF/X19zPcOS4v5hG2GRmlw9Ga1ermPKBJ1CvqpHva71yhQSZruX+wEJJ+MxPFYo
	 SH0hDr8o8clBf0qkgSegKBR9eMAXCE2FTctej3gDUilgPNZF1HAb3BOSeip/RyFkfZfkP
	 dggjaXjhK366L6cFXod9yOAxOId86BpcLBUdZWPK3M7NX1tOP6KQLLo5y7Cr5v40RBiFT
	 dy3NvQ52ZHIyRlpab8TsRSAeVWhzh6dEX5ZSJlz8mXKGSXT77dwfyj/30MTQjVSz1Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qv4L9rTAfgQeSDc9DDXAGCejcVktgoGd86ZXaEF2Ox0=;
	b=VZ7tv6McKweugkeoQfjJVwHTwu8AVORVy6gdjf8+lbSfKBERP87W2k8G3qktHHIE4Ifx
	 x1hY8pQiWpmt+0Xhj3f5NYM4QYmk3Fx/6rbS8qVu7ZI4MZR19gstXXrjR+mpaWmi0Tklc
	 HsRIzRufhx1Gqiv25z6rYlX89+pAMKFLizxIIm4OdbKSG6rUaQ1l1TYde7ruCu4zx3dk1
	 oD+JcHsv/90uD8neDkhNDYKmqy3HaOled8ddqwXCpBVx6QI6RoqkkgWNkKT6iZX4hoj3e
	 /llCfP3QtB9F/sIjJ+8Vd0g3Zs4ELwQbSF+Vx32l2OQsX0o79odCUaZk2xyg7NiIDxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o/43dMwF";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AAD606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 20:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5AAD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/43dMwF
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3208300c88.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451316; x=1798056116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qv4L9rTAfgQeSDc9DDXAGCejcVktgoGd86ZXaEF2Ox0=;
        b=o/43dMwFAPj+aXO8kIu1RS+5N1nyNS3MZ9GbAt8N2ruS5EzW2RSE7xRdXr/aWA/KYx
         JXCXvu0LHkL6bk93jil/kwvDuBjwNlkz4LDfoqkG18W4kMVDkGoZdXGxJu97vOoKqIap
         B+dwBtVj+v+oDX9ZBum/bmHLfgCd+bWLHuoIH4gFIml7qwIkBXPPgzCm20GTpYgCWQxZ
         wXoeddMDiCjK3dbMTNneelpksLXkMg2D8RjVlnzjRVA0Zdbf+0BCnq09Q9XFmOGesrtG
         89PijGMuDi387/Bvra7hlzqfMS2+bydLSm81M0E0ls6IKPvW9NK9qr9s+BEhw9rxGHZR
         Hr+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451316; x=1798056116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qv4L9rTAfgQeSDc9DDXAGCejcVktgoGd86ZXaEF2Ox0=;
        b=2xZqH+Z+ZLx1ZkdtauDj6KtxvqGiQfV2KOiaIWSY/KplClfYyoiv8AY6yDMdVyjefE
         dJljviaPzOB5Yjph9jAkXt6CqGbdciPAw2y+p3TFvDepKDQyuk/fNiKyNiK6M6VPMsj9
         Kcpc4etoz5c10MA2F+SScmvJ1XqXWLsl0Kp3Ckggxo1v1DBmp5gSdMSxPEVk3puQksn6
         XjgKi8y4o0C9bDSZVqel0iXjes5K1S7NpDRkpbr9lmu4nw8XNmVe6uQYVQtGbmig9w/p
         dWKut+w9NCEP90IN8LUYhCeqV/gdXvOtXUpVqjop85BNYikN33jilhgT6haiYe8mWpDa
         sfUw==
X-Forwarded-Encrypted: i=1; AL+hErE2wqbvoeWtTLTK4wi1u5WjTNrCT0ycCXmpKtU6g50dxZq4ihku3MqSJGGc8mwZECvdabo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ2BmLKLvn6kumpgxakL0ExEIFKfGFw5BwR8mytwXAfmRwUY0Z
	J/DY9BoHF7VOpNKbwXpOxmiY4WG+AhMWpaAo+FzOQaanWDMs+j66D100
X-Gm-Gg: AZFdTZe3JH/LMqGSU6lSQXTNMwKn3RQAsrdOkYVbRzOuytNwUZS/amk7UdQKVZqCuGn
	wggenyPpJ5g1Or6hlFXFIAlUhQhmZ6kG00yyx5/pPD4n8fIl3dJlv4PaC6z2DtypgUaQJFJK+HR
	DcGey7juaHZc35bnR4XD/hEjdHMTym0i6YDuwuo1FCTjoYMgbbKVd/9NJAHVDVOCXX2RlI6Eb2w
	sSyM1HnsPdiv8KDQx2jBLQpXd7QlAM4C51ISe6EeiwjpKWkGXlqwkzZvfmaxs5U6OOst2hq4vRU
	YdwiwCEMqa64zS3beHD5Vtxo3oNNDYCHEDGaqco+bqBZb1YEQA15u6n3M3RY4Gffd9mX9sSJ3X1
	wPn6o70tVR4BP1SdoqsIHpCypyVHNyPTskapcuZyZJCxsPWQQt0yrmo3WelnGEku9NGsPbh5WzJ
	t7SPmHdPcIbfGcmC7pSvpXuHew2F1aqcBexFRZ2II8zuAO0gK9WM0mEllz7Z9G303rwo8vzUc/9
	0vHOsPHaDUYhKgDRQP+Ju8KmnD+0eO2juzaYCKFfa+zQGNm++WDBmtknFkATRn7+M8YRp6BBOIH
	PCJ2WvoKYswQVF9nIcS0BROiCh3/eiGQnG5E/56HN5EFSEvpqAiLVQ+4IX/DgHY6A/8Jul4RliH
	w46ppQs8Yz9wq6OoLDLQ+gx4obVQGitcv7SXfo3VtGW78BktfYV/47lASUhwLNg==
X-Received: by 2002:a05:701a:cbcc:20b0:1bb:388e:31bc with SMTP id a92af1059eb24-1bb388e3547mr424499c88.1.1797451315556;
        Wed, 16 Dec 2026 12:01:55 -0800 (PST)
Received: from mx0b-00164701.pphosted.com (68-181-17-225.usc.edu. [68.181.17.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12955554c88.1.2026.12.16.12.01.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:01:55 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Justin Suess <utilityemal77@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	Tao Cui <cui.tao@linux.dev>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] tools/sched_ext: scx_flatcg: Fix a sync wakeup stall and a cgv_node stash error
Date: Wed, 16 Dec 2026 12:01:43 -0800
Message-ID: <20261216200145.99303-1-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hello,

These patches fix two problems in scx_flatcg that we hit on Linux 7.3.
The code is the same in sched_ext/for-next (8c5152f540fb), which the
series is based on. The tests below ran on Linux 7.3 (AMD EPYC 9634,
168 CPUs, bare metal) with flatcg built from the 7.3 tree; on for-next
the patches were only applied and compiled.

1. A pair of tasks that wake each other with SCX_WAKE_SYNC can keep one
   CPU busy through its local DSQ, so that the CPU doesn't call
   ops.dispatch() and tasks queued for it wait. scx_simple and scx_sdt
   have the same problem, and their fix is posted separately
   ("tools/sched_ext: scx_simple, scx_sdt: Clear SCX_WAKE_SYNC in
   select_cpu"). Both clear SCX_WAKE_SYNC before calling
   scx_bpf_select_cpu_dfl(), which is what Andrea suggested for
   schedulers that need their own sync handling [1].

   Two threads ping-pong through pipes on two CPUs, and a third thread
   pinned to one of them sleeps 1 ms in a loop. Without patch 1 the
   pinned thread was up to 0.51 s, 0.57 s and 0.51 s late in three 45 s
   runs, with no watchdog exit. With both patches (and the race fix
   described below) it was at most 21 ms late in a 90 s run, and 300 s
   each of unpinned perf bench sched pipe and stress-ng
   --switch/--futex left no per-CPU kworker waiting longer than 21 ms.

2. Since commit a3a81d247651 ("bpf: Cancel special fields on map value
   recycle"), deleting a cgv_node_stash element leaves the node in it,
   and the next fcg_cgroup_init() that reuses the element fails with
   "unexpected !NULL cgv_node stash". Empty cgroups created and removed
   in a loop stopped flatcg on the sixth cycle in four of four runs, and
   systemd's own cgroup activity stopped it in 4 of 8 45 s test runs.
   Justin, Kumar: Cc'ing you as flatcg relied on the eager freeing that
   commit relaxed.

The tests ran with one more change applied: a fix for the race between
cgrp_enqueued() and try_pick_next_cgroup() that Tao Cui's patch
addressed [2]. Without it our stress test loses a cgroup for good (a
spinner per CPU in one cgroup, eight threads sleeping 20 us in another:
the sleepers stopped in four of four runs). Tejun suggested a comment
for that race, since flatcg isn't meant for real use, so it is not part
of this series. Our fix counts a cgroup's tasks between ops.enqueue()
and ops.running(); we can send it, or the comment, if either is wanted.

1 was found by model checking flatcg's BPF program against a model of
sched_ext's dispatch rules, and 2 first showed up in runtime tests.
Both were reproduced on 7.3 before their fix and retested after it.

Cost of patch 1, with patch 2 and the race fix applied in every flatcg
build (benchmarks on CPUs 84-167 with other jobs on the machine; pipe: mean
of 3 runs, ops/s; switch: one 10 s run of stress-ng --switch 42, bogo
ops/s). Since the benchmark tasks were limited to CPUs 84-167,
fcg_enqueue() put them in FALLBACK_DSQ rather than in their cgroup's
DSQ:

                              fair    unfixed  SCX_ENQ_IMMED  patch 1
  perf bench sched pipe,
    pinned to 2 CPUs          87.9k   67.1k    62.5k          71.0k
  perf bench sched pipe       89.0k   67.7k    61.8k          57.9k
  stress-ng --switch 42       6.55M     -      0.29M          8.75M

Inserting with SCX_ENQ_IMMED is the other fix we tried for 1; it sends
every wakeup that can't run at once back through fcg_enqueue(). The
unpinned pipe run is the one case where patch 1 was slower than that
(56.4k-59.0k against 59.9k-64.4k ops/s). hackbench and schbench moved
within their run-to-run spread.

[1] https://lore.kernel.org/r/axLiLhjAB9KwpVjp@gpd4
[2] https://lore.kernel.org/r/20261112130934.563321-6-cui.tao@linux.dev

Mahdi Alizadeh (2):
  tools/sched_ext: scx_flatcg: Clear SCX_WAKE_SYNC in fcg_select_cpu()
  tools/sched_ext: scx_flatcg: Free the stashed cgv_node on cgroup exit

 tools/sched_ext/scx_flatcg.bpf.c | 39 +++++++++++++++++++++++++-------
 1 file changed, 31 insertions(+), 8 deletions(-)


base-commit: 8c5152f540fb3d9811aef1c94b8c3c959c62a2b3
-- 
2.43.0

