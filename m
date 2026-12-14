Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273554;
	b=mVyvEzA32VXHkkdzWUmoI1ug8XNhB32QYvGeIo2hQFBuB6DYYmrctEXry0mEzC7is3vA
	 aK8mpxMPLJKTjCc8wm+KVClBc3QfHuVO2MT8cTwNgKqpu9+OSBesU9FlMfYkaIWx/j+o6
	 iQi5nqeWMefXlqRXNvbE/BjjPDi6UrojxH8GeHhBJRxzw1PakmEaER4tc7flaC7o0fHuw
	 MqCjwiIhMe6M3E22IZ2Ne7HVYqKEbjAMdq88H5RzlNcClSG49xEJWkLs7wXqCb+C+qfiZ
	 th5AlYJRxxbaTRGV/huJTasCp36beYEmwADE3xan+04F349TTlzGPopzPYIfxN/8oeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273554;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SiXZJu3suzvqC/N+z/wA7UigHFob8FjlH/RbhxYNh8k=;
	b=Rl/tCY2C/1vgzWEFt1cuhugwUZikJBJbVr/0fDTsBPnwp2S8nogd4uRK7cBVS9yOYYKk
	 tQJixxP+cJApfWw3RaqVjQwqH9QDLupCdC/NE6l1B9CeOknDlZma8MIKcaq5+hQmzxUKj
	 V+nb7xfWOGptjp+rIezBZ2YWHK37GIZ9U9pjoe4886RS5qIDLv1Z7AAYVr8mLdAulXCUL
	 l4y9l3oSaEAp2g82ox5HazwfKS+IzQjjJrKaJbfDJJDaDuZcyzyplLyzcGGiadZfY32XF
	 hCfYZsR88YQVcAQhWEWqHDIWPYxlKoT79vT/TfJm7oP5Xfd5l0KmUNN10r5tAc+2p/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLEUxeR4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B080606A31F;
	Mon, 14 Dec 2026 18:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLEUxeR4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ABBA1F01564;
	Mon, 14 Dec 2026 18:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273554;
	bh=SiXZJu3suzvqC/N+z/wA7UigHFob8FjlH/RbhxYNh8k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZLEUxeR4tlWhA1xidKAVAngz2ltsTyDzo4QCH3tGZPdW8cKNucgn82eo502OrmE1u
	 3fMu7ySjG6o5yhWCors+ulGhv/ehDi5ORCkQiHP2ebijVMl2JaZqqkwkkBfJwXLWyY
	 QasPaGT2aiKOnK54XFbi+rPUPQUCRP6RwlN3Dnqp4YX4LsvY/Xp46LZ9ZFc7MyAWlT
	 GgCd+uD0DIIj+6VzHnOfF0vDRgCFwMjD7ZQpJHA1efxzuae3Fp9fhe2wuHKVGWCSXy
	 k0lFLNjhdKC+bNnOs6/AokQn/ooCSxKHY+ZemO6SEjtMgszgt34M8EHG/9FztHlmwx
	 ZZd3BppDTAGwA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:17 +0100
Subject: [PATCH RFC 04/10] riscv/uaccess: add might_fault() to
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
Message-Id: <20261214-work-lockdep-nofault-v1-4-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=712; i=brauner@kernel.org;
 h=from:subject:message-id; bh=RZ0O4wFzUSGvEQ+PWjCIXWxL3Gnqz4Opp++j4AM71Zw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDevLBHcMlyaJgK+lW9TsTaZOSpHSWEnFxO6V
 +pDXt6DSiGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3rwAKCRCOsFbVPuyx
 LXpKEADLi8AmQJnglhvuKTE5RRgMUHP37JcQ/zY1f1Wg46bCN9oYgDfybvagx5107kj/qe0urSJ
 oCqjl50R/tLb/X3609MIkCpcZ1N1yoEhAyjWyp1teebOAQ/3cTK0C+0JSfoQkgJs9YZsyqzbIhU
 AhPnSd4Jq8CvZsHP3kaXr3wOK7N7pGsp9SCHdiSNyMEi0KLzktu7n1qS/QlwYcBcYHb54gfLKdH
 C6IjYOrdFsx7nejJ5n+TIOsc1fu8HtbDSeqlVdx8Hj1FtMJ2GifcQCoCX5xhxUMbcT600dLQ5Hg
 2X/VZvpN6CybpkKsMm60f6KuMUl0BpsWu34IZd8wZ5t0vBrS+XS9Np4IYqKTN9njepPFuUCRibo
 lm371eafwDSzPNP2osKneNknACCYadpz9QprpXokWJOBenDy6ahCRXse29k4enzHadb1qzhyPnD
 FNt8CALXlrXy6Z7aTfFUNc5zI2vFQrG8l03Cz5vF0nIWb4jCxh/oMbOAdpuDe6pB8jfxrtNNS+H
 aXnE62p/5YgsWZPMnV7a+CrBvcYx/TlLQnzzkZGSN/7pxgVIgP/6/AR3TJalsE3dmQ9/rW8MroJ
 kESNuh0tREEclA0LAW5shoUuGvfxdiRIi1jZu/oflhuBIOe0cQcgMSWDPYnDR1UguKLqSdSGUHb
 Kqxk3kvLoZ45JLA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Call might_fault() in user_access_begin() so that lockdep sees the user
accesses that are done with the unsafe accessors.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 arch/riscv/include/asm/uaccess.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/include/asm/uaccess.h b/arch/riscv/include/asm/uaccess.h
index 5d4ec15584cf..914c82ce23d0 100644
--- a/arch/riscv/include/asm/uaccess.h
+++ b/arch/riscv/include/asm/uaccess.h
@@ -457,6 +457,7 @@ static __must_check __always_inline bool user_access_begin(const void __user *pt
 {
 	if (unlikely(!access_ok(ptr, len)))
 		return 0;
+	might_fault();
 	__enable_user_access();
 	return 1;
 }

-- 
2.53.0

