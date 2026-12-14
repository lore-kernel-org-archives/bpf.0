Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273558;
	b=MEqUvfVYwKVWbKCory86+eXBEWFcGvgaQtkLE8MdL2j1CNEvBRdJl72SYN+EfiwQirjC
	 j3uFczSSbrXrinm3CHPQ6CulSSz2887bIxazGaNtiTCd+J7sSaNSmg48b5NU+kmt8eJ2s
	 1RYa9wiuQgVcWuvn+XzCOtf+aC5gGmFer8o2n/nalYCp0WIXEM0bAMqz+jsN3v+2zfdUv
	 r2r9SfmaZPDul0DS/DkAT70pUFak5r/RhKIMu5sZSlmsMxBb42KIZRuZnUJyKWA9sYhNB
	 jX3zc5IX5O9I9wDACDTh7Zr6P/Q4WvAQTqqZn58HbJ3tRHj6mQOKTypTIvfop4OKpkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273558;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YfeIwO5bXO6JO5yHntBInJoN88b/DxbDYBKY5uIvdWo=;
	b=SwVTczo/bNET2UIQkUK1PmF2Nu3+F8YAYO9o4z4PAlh8B9GOrPt3K56sqHeTD3gCZ5MI
	 uPhgj/wSNnmxFkFX+SkuITRftPZsJpSgcS4MeUg4PWWqVRHoNx8vQmMOLNoxD/ivlQncR
	 p3QctQ5pJ6R+Ghzx6HAwWB/xMHRGSRTbVPdU9lb9MHgWpAQ9dhcGiHi8hoPkH6v0zJTIr
	 JCSTzrHCQr7zFgKrYGnxi1N5kiM71CfdoTqBn3V7hsjsf7HKZhVLbpTvN6XTVIyHweVa4
	 ycboQftmGAfefSlRPVqg2o2A33L7z8y792XWmCYejW+ddXci1KBUqFvA09lfKGhKMuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDens+tw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08EA606A31D;
	Mon, 14 Dec 2026 18:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDens+tw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D27F41F01564;
	Mon, 14 Dec 2026 18:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273558;
	bh=YfeIwO5bXO6JO5yHntBInJoN88b/DxbDYBKY5uIvdWo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EDens+twraeSKivd9WFA6UQ9rux0wXmflRl/gvLv73aYv0WljOyEaV5U+jLJTPuJr
	 Zyfg0SbLiy4x9Nw04zfEyPkp/9CGvChlnDm2e80EgFCgdRHOQ2P/dT9JZp6Qcwr4qG
	 3fSeQX5DZCFV6Z8vYsqAxjLq5TuzDFILJlaPl3jf9rOwbuH48ehnOtqdpV0zxhfy0h
	 oVqJXy3ioR/yoNYsm/bygzPLZAOnVk6TCDRKc9hglg8kxJxSGvNIzCKm6+Dzk14vgS
	 6I4xL5vMTeAvjNsHfMn22aIx/vNNJZFcMM6bbKLrekukruuTZT1kp/jQ5HnKE8mF6y
	 XylWTUHs2ysYg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:18 +0100
Subject: [PATCH RFC 05/10] mm: tell lockdep about page faults in kernel
 mode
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
Message-Id: <20261214-work-lockdep-nofault-v1-5-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1025; i=brauner@kernel.org;
 h=from:subject:message-id; bh=0aL8rSh3NOiY0eBE6fHth1MSZK3PtkSumkxHxZ0lEVM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDewW+07tchxYsUhBn/efvHqPT8zGRvPJWqj0
 sjiRxQurSGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3sAAKCRCOsFbVPuyx
 LQD5EADckWADTLg/qo3Bf8WpeP2bIrhTEVeJG7oEoAAQynBfz0CykUfZcqdtCXqCsJqKKuMLBx4
 Kqyls7cIAY4UlwemMA5ytRfOuzPloaUd93+ucVWnK9vhv9zS8aMo0e1Frumzs3yGkF+XqBkBlf/
 tXEs9RLmAhOs28gftZ5U4v47UO9NkJsTjEFSmu6TMSClP16esU26du/N9h8DON99eQF1xejDF7Y
 266xWyhCL8pDGgh44y8IF1VUvbbD9bltcMzW13uYuVRAsHVMdXowpFTkADj+lL+zN7L3NfFjGg7
 qW3CuzbH+jBKV1vqjhkRkS0sPY7k3/OWcgHDfZ2E3PZO4pnQiDybuSaaZWpC6o/5swGBbzGkcpG
 TLYzj+qHZRw7cNFigRDt69IJYJ1qn6w1hY5h64y5zON9Ntp7xqlCaVqc+Nli/1Trz8G1SiEo+BG
 DOdCvFl0rcVa4YJYwlSV1LDzs/aBtq+zXvq+Bexq5vBh1kkXK1CubcZzNG3/NGR/Az6y7y72Dzv
 eZOfpygQV1H7SP8imK9DJpYvJHS85JTa391t+E/ziMJtNcLZ+u5a8mwGZIeLR7HcfyKC1Uznwvc
 9HKnORL6/HRwzfWmQp7csSoz14vbmb4KhSOAwWEpVXijvga1vm8rINtC44w3D5FqLWhfNFwpK9f
 3eRrBy6WfiPJkXQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A page fault in kernel mode takes mmap_lock with mmap_read_trylock()
and only sleeps on it when that fails. Lockdep doesn't record a
dependency for a trylock. So it only learns that the locks of the
faulting task are held across mmap_lock when the fault happens to race
with a writer.

Use might_lock_read() before the trylock. The fault may sleep on
mmap_lock after all.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 mm/mmap_lock.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 83b7d3ded0dc..9cf9706c872b 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -536,6 +536,10 @@ EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
 
 static inline bool get_mmap_lock_carefully(struct mm_struct *mm, struct pt_regs *regs)
 {
+	/* A fault in kernel mode sleeps on mmap_lock if the trylock fails. */
+	if (regs && !user_mode(regs))
+		might_lock_read(&mm->mmap_lock);
+
 	if (likely(mmap_read_trylock(mm)))
 		return true;
 

-- 
2.53.0

