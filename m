Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273541;
	b=136iT68bC3gJi/7R2VEmf52r2PQC8N3loJi+Vnu3/pzyuN79q4eaW35kkegIjoaYEmPG
	 DIqm/4fERFVFuZ/2CujjOF35S2BCQ7fFpyb9mknnG92cYVSTY7h/AKW5v8mXtk8PAsb+0
	 LtZA5yPgDjhN/6ES4E6AAIK1NDX2hcD+GpdopCiy+lPvNkz628MOnuzaNbJ0Pxyk0D3JP
	 RNq+Nj9XhiPbdDvIB5bVRhCSbiuAmVBS6nvarACvobqzxFDGKgzR0hrlJhCVOS06pvmMg
	 Yn8pq8vkMuRuxxp6jCs4nGSzPmHhk1hyT/P0+kOQIeRgQDbNGur3s7HmQX8p7CqA8wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273541;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RcvWDp6+HufGXNIyRDEOectjQXhO7+DIZM43I7S/lUs=;
	b=Frpa+Qx78W+yGMgy95O+OmTx2uHjxp/ezcqUWbD6pfiM3QSQ0BD3NsQy8ylfYIm8wlJ6
	 ZVxlsZq3SiiSP6+JSZACYMMM6n47I6pY3OqAmmoaBbM352Rj32WzI87AYTUXeRIaP1iYJ
	 pIw0m6IJjguKb23A+McN+5/SM1AB0N9tjdn2jZ+/m9NrZsGT8Mi4cOF0Iei4/t0RqCxIf
	 nPu+bYNPLIyfDK4jCz2uywSEvlp9R7IxjHhqO5KEqWEn1HH0tZn7ehnCzUaBqjoxe/u0/
	 gwkjcyQA7OoxPk2cyEurqW9RtbEpAfRlyGe8+VO3NbGgMlwhG/J9FEWdDd1GteRkM/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXTMXEwJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA9D606A337;
	Mon, 14 Dec 2026 18:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXTMXEwJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA42E1F00936;
	Mon, 14 Dec 2026 18:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273540;
	bh=RcvWDp6+HufGXNIyRDEOectjQXhO7+DIZM43I7S/lUs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dXTMXEwJbdf9vUpek+5RGiZdu9szEvxqejWT+YrfrPzkpVY0gKxuSpGhxPD07sOAx
	 Fa8DdyOG6wj+O5lE7DMfzx2S9uMyA92R2lyGMqxkRx9d2/8zfL+EUYoThCiteUgRDk
	 9bpqTAc5TTJR0u7ZkGNn7OBbPOSzV7lTIQ+4o9GMwEb+902Vvo5D2KizByuqwa0G+o
	 fvyNBSIjBCH4V2YfB67priiVU9VDvUCbp3osDSLwtPBClkzlPtudIh7EG0WlHlIGbP
	 XaR9xqkgp5b0zBH0ycX0KdYz3pomgXKBBDOBE0uGjoLUjLFupkJawlb7fN6qbiAnqu
	 xz8ftlRX9hBQQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:14 +0100
Subject: [PATCH RFC 01/10] uaccess: add might_fault() to
 user_access_begin()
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
Message-Id: <20261214-work-lockdep-nofault-v1-1-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1744; i=brauner@kernel.org;
 h=from:subject:message-id; bh=3HbNuylaozcjz+WwRxuy4l68jzrMFVBvSrjkJtpqYzE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDeqpkeN6LLHJ7qnNfSH0XLc4A2hhfFYwGl5L
 +xetzcbQiiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3qgAKCRCOsFbVPuyx
 LRycEACc3I74fCR5uf/hGlyZ0cH7T31mmA1PN6lpAwBzqnTGZSkxIP3mCiJZkSZugz2mcGkpaU+
 Ne52okWrsM/p+8W2wya7G/K8lBms8ut8LeSOvqZPZsT6+xjZOu2ICxUQ9LOzDAOopEIa3OuwcWm
 mBfkyWTpNLE3NrRkSHmlAdwwRsXmB1d6gtxiuruJxfhCZ7lpX5UsnI2JZAmHpWTOCz0imh+aoWa
 i43GcDc66fA/rH9uKKZvBQ5IXLwPAwtBNBaPOKHDkI6adzrFC6o0enFy4gyohAK9PO2Dd+Awf0F
 UrVT73wgwbN8sGdBW6uZhgX4prBa2p2vGe7q0/dZ6VU5TeJtxwMNjgE3epaTYGgDQyhnKWEu4ys
 bjB+txlDb3Ho5kTzMJ/NIy4gxc4GD2b6MqiICqRWwgtf/Q4ebiVm5GgsB9B6HFR7/WALSpWJ5Zq
 vpa3QDKSJpEkwBmGDlGR6wKmXdzFP+c1i7sx6c6sc66mZqWKZkgg+EirELn0wlfkztD7K2bOk1e
 DqQY8Tp7MOpdHLT9b6tI1ha0te4MRe6CpEUMU45xeIx+WdErYnJlgyrdW0/9ECrFRf72otY+l4i
 YUbIKBpShtUIV1MA4A3WGHGWa8mrBnYJ2ZesKVkx651a+CIwBu19TUf+IS1Nnbs1GFOUld4PUsF
 yVgjm9yJQxCXjSA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

get_user(), put_user() and copy_{to,from}_user() call might_fault(). So
lockdep knows that the locks the caller holds might be held across a
page fault. The unsafe accessors don't. A user access that is opened
with user_access_begin() and done with unsafe_get_user() and friends is
invisible to lockdep unless it really faults and the fault has to sleep
on mmap_lock.

filldir() does that so getdents() isn't covered. Neither are poll(),
the signal frame setup, rseq and everything else that uses the scoped
user access helpers.

powerpc has had might_fault() in its user_access_begin() since
commit 7d506ca97b66 ("powerpc/uaccess: Avoid might_fault() when user
access is enabled"). Do the same for the generic fallback. The
architectures that have their own user_access_begin() follow.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/uaccess.h | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..35bee9c92581 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -685,7 +685,14 @@ do {							\
 #endif /* arch_unsafe_get_user */
 
 #else /* user_access_begin */
-#define user_access_begin(ptr,len) access_ok(ptr, len)
+static __must_check __always_inline bool user_access_begin(const void __user *ptr, size_t len)
+{
+	if (unlikely(!access_ok(ptr, len)))
+		return false;
+	might_fault();
+	return true;
+}
+#define user_access_begin user_access_begin
 #define user_access_end() do { } while (0)
 #define unsafe_op_wrap(op, err) do { if (unlikely(op)) goto err; } while (0)
 #define unsafe_get_user(x,p,e) unsafe_op_wrap(__get_user(x,p),e)

-- 
2.53.0

