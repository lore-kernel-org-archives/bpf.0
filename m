Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273572;
	b=FRNSyDE/nWcp+BNkLFohtPO9XmdF9LHNHvTfEtmL8I78mTfxrEs1zgkong/oeIeo4sCI
	 z6RHoqbL6vsejtfCk46Uz7WY/Dd91aDU0RrXhf65kcb36VCpbCyV3vJsnEG9gj9Q9tKVQ
	 /oyiyhsun8N+9ndygUn16O2vaEmFwGNJQ7xQ55rM5aThc/ZuRpKC+c24Pbe1W159CasAE
	 bTsHmq3wkIkCjm5AyZSOSFbWQErYgmxmdSAXZ3rlugY/xeDKAoVu3dCG+wqEPINso2KeX
	 EQ2IS/KTjTzo3Qcnfd9qhIXMTR8pFRuuAwEjJH50NV9MT59RZ26A6eTlSXXzHbrJGDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273572;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xQjxCMceSRQB0JNxkEqN916qTMK7NOQZmUaObf2xaMA=;
	b=TCKTCHSlh4GU/NKG3wXxT5Ngnl7KOcaRgmfX2SVA5ANko+Kdt8hGA5fDF1pOzaq/c8Pu
	 6i9308rshTxGS33Dw3/SmZIi7SRCc/CFFqVGxJQMKwFZkEV347VLhrMcJE4a2h6qwZarC
	 4zaHkv+9TqcXFQ0uw+pblMzC5mj5JXGeC1Q6OZ2BUNXoYdOl1xGGniONqFn7cFQVDvUgj
	 MCX9DmbUpkppBgEuhJTDJje1sf7APkCk4bxgZL2N1fZQ87Dex6MeLLcyC0wA3b+lhAzF4
	 bSdNRZHbJJ3F2pmhYuL8d2N3hCxTJwG2hjZAhHnSARu873ZoL7BiDhS+GZMShmBkhIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k3z/ThcI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AE2606A321;
	Mon, 14 Dec 2026 18:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3z/ThcI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3011B1F00936;
	Mon, 14 Dec 2026 18:39:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273572;
	bh=xQjxCMceSRQB0JNxkEqN916qTMK7NOQZmUaObf2xaMA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=k3z/ThcItSbKQtVmYCPhzcfXk+uyhvBB++WhKUazRqbG33p5FeaP030JGIWX5wE0K
	 aZAMwlzIJyCvIgeG4fea+VZW8pHaPDoz5oICC+XF+EdjceoykFv8uCCXmJ7Mm2TvHT
	 zGpzG9Tb7D5LF+zMjjDBeXPYPgSDtrgUQx0KJwHp77CSDbIbbKIH6FD4yPFD88kDP/
	 vMVlH66ju1WbY07qIO6EJx09C2sblNeJWw2FJ9Nuhkju4uUccnXgSb5CPxppmO5tWW
	 Fq8QnY65h+n+KW2MxAl+zo62BW00sy6p39FGHjzLZwmXNqqUyKegv0bX+x8bqCD2EF
	 KMCepJyLlEHnQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:21 +0100
Subject: [PATCH RFC 08/10] mm: give mmap_lock the page fault wait type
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
Message-Id: <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 bpf@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1023; i=brauner@kernel.org;
 h=from:subject:message-id; bh=nkZtUlzQ7tVh4uMAJ7AnlOOhomRKTAeuInDhI9hnRcY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDe1nEo8IBHx9+Hon962YPiNMP77bHlQoG+yv
 v643GGBUniJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3tQAKCRCOsFbVPuyx
 LV2tD/93t2ORdKSBvaUs1Q4AtmQEZJ0QyIAmEWOzAgbEhEyOyo1zz1ARlyT71b3uChm1NxYxnLY
 E7jEYfmXdUXtXnsoQAq1XcMeY2gY2/rRWTVC1XKFz2H0Wlfh3Z9FrcpAfDYOPhvbOhlvIErFJs6
 A0HP7BBdc+Tcf59i00SbxaaTNgzE3FBieOA6dZevaoWqUoZO7f9s9Xw32ZEhKPcOoAWI3aAg1bG
 YSqw2LXt2VAXhoJOHuAAbWPCiQ5HDeH3tF7a+bcDxQaHujuKp02zBGLOX4+M7AHfxzQr2m3+NmI
 xzyzixz6tTOc04usZq1aVmc6carGioX1hh4YuaZ2VYV1SXiadXCejNelujPqz9xuyzb+BWWDM04
 RjuyZsxaZyORKdMenWE8NARLzuENYg8pIGoPvLWkARTIeQoaj2n/C6Jk2QUX2RXgg0haq5QLb6Z
 cjooy70i6bwkpQjFkEikvibpklCxQ+xyUhWEeBhD3L6Jiq0Wh2LR84CSX60iA71kBzbQt4jwnwK
 GjJ81e++OZEUHkTVGl8WwVCHLe9oSspMoZoFVcoJ2lj1lt1Hf4rdB3ZVFoNHhkA4JssA1X7d+ZH
 h/C1y2IVjHhlNSb52OkzA4gRQCsVQZqcKoxJnVUr+XabPX5Fz9pt3b+1VTWJoSq+JV5u3uY6/Tn
 YhKSdtUEMvkjLkQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

might_fault() takes mmap_lock for lockdep and so does everything else
that may fault in user memory, e.g., gup. And whoever waits for
mmap_lock may wait for as long as a page fault of another task takes.

Give mmap_lock LD_WAIT_FAULT as its wait type. Lockdep now complains
when mmap_lock is taken or might_fault() is called under a lock that
was marked with lockdep_set_nofault().

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/fork.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index 8b108ed37152..4ddea7118c6e 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -1083,6 +1083,8 @@ static void mm_init_uprobes_state(struct mm_struct *mm)
 static void mmap_init_lock(struct mm_struct *mm)
 {
 	init_rwsem(&mm->mmap_lock);
+	/* Waiting for mmap_lock can take as long as a page fault. */
+	lockdep_set_wait_type(&mm->mmap_lock, LD_WAIT_FAULT);
 	mm_lock_seqcount_init(mm);
 	rcuwait_init(&mm->vma_writer_wait);
 }

-- 
2.53.0

