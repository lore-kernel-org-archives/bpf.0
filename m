Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273550;
	b=uR2vMgEaw3cj7eri5nE5SXvIZ6GsM0lWZGXA9dFZGlDO6JqW7UmfXDvF/pWUAd6+d/Ip
	 XYfogth30V6ygj1hP1XjH5FMmIvSQYiDYR9rWeogcWHQAPposD2wkU+PrbQO9Zk45nSM7
	 teKfYn1Ba1pWU8LTrl6ipHpFaAFWrgW7LbhkyfD+l2ObV5uVtpfC2hGnFHoXnvtdhKUx5
	 o3v0P9+kd1PISbzLwVQ6ZuJEag4s2wh2sZ7rmKMUGaphaiQbIkDc5hH896Q+bHX64WQhN
	 KdwRFjbpkAARnRH6WWxD+ZBLgamygxFLTmBFBmA1/NvlsGK0K6b9Id7QSiwYeVAiR5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273550;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mObAVQ2Arny2yyGFw/X9jaLGbIFWRkJIx2FDFHdxNME=;
	b=c03y4/0k9ZPeD96vAmX/NViq/HTZATXnnF6qM+VYQmxbhfmBmEPZpiQOaw06NzyNb4F2
	 UF1UAKi/+hC/T7Mn782pg9u3T2sDIZE+8EoYmu795SZbi5rbw0x/39FyLJW+H8j2+1tAw
	 1lsgLQ+wLTscXUdV4n8CoL1HiPmvJ3yGst9BeZ6z7SHfR4A+QLadDA8s+kRsR2pBmK2Ft
	 DI3CAsUizRAog/ByODB7skMCy5XNzpWpwSDV6mliln07H1KTCYsuWQ+XfilK3DIojYlbb
	 +5nlaANRUifSro91yt6PJFWrfY2Pi8i0uUhfXKxx86fNMHLP9pNln9cyygvzpu2QeMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P31stlk+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DDD606A327;
	Mon, 14 Dec 2026 18:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P31stlk+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63FD71F01568;
	Mon, 14 Dec 2026 18:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273549;
	bh=mObAVQ2Arny2yyGFw/X9jaLGbIFWRkJIx2FDFHdxNME=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=P31stlk+Hji6r0WZylGLTgMvD83GhXze8LDKw3nj5NZfI1vJ4rqThHPfM5oh3bXeb
	 kDkUC065akXV/upJB8pX48qL3hJeIhIkFmPt8/whEC1dq4AsOXw6JK+LPaegG17n/9
	 8wmCWrWwLXvTNZf9Bo4J0lxTuqKxtxwlE7jUwCdaKW/D9jy7vewyQXAi+3qzQjep/U
	 b2A4yUxSeyUwuSk1Kc9eqhXOHypHD3Jt/k2IGqG2eNFiQzBmR9MslrmzUBi/mhJ4Ui
	 44apzD0DQY5EPFhNOb51oA5DjydB1VOnS7kqnl102Yp4NNIZtX3F1y52UNV150bAFS
	 FF3PK7/yNpmiQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:16 +0100
Subject: [PATCH RFC 03/10] arm64: uaccess: add might_fault() to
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
Message-Id: <20261214-work-lockdep-nofault-v1-3-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=711; i=brauner@kernel.org;
 h=from:subject:message-id; bh=xm26giZi6WB0G3pLrq+J09zVAlJ0uC/sffZURLDenxY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDet4U9FyjJkRcVMgkdeMNzGUrqfytGUJDapn
 CMZwS0eKaSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3rQAKCRCOsFbVPuyx
 LT/rD/9XjdkAMkH5jlJh47Znv+P8Sg40ecozNsUOuhNraWvdvEwxWmVn1RlHh7owS1U8Lfs7091
 6W25m/DldWrAFc1OrQ0ezZL4ht8JuhpGlpzNBj2CQjBykl+ZJdEq6oyhx2PBKXcn4YSW8dCn1f6
 DHGrUr9A52PndvlIyR5LgNG2DF6y7xaHvFKx/6P8eexSv5ZhSOIPHNvTEh7txhfXr5M3f0IR+RL
 6uLygcyR1Hua+L13lToY7/3X8/ddHEARaQeU9HZ5dMQogVyAo+GKBEGTh4+zRPsx55GZ3sz8+Ib
 2HR/S28PrX8emU1lCUwooQ2mkGrx/XcdDVI4txb5MHuxNuV0QhTcMpCuVy+XSqmWsqSx4Jl2FRW
 UwjOE9gnTeUi8aX+XK27v0Pk21LAS9tGQcYf8GbFgIWLdrv9++tgNIgIY5SVylEGxe8YYZ5G7JN
 1/3Zn4vWd3T+CExLq9clGgeFOIIyw+lRXt7ZIGGN5GmgjWdOTIQ83xhIu0JbQluw7wAYtHA0YOd
 Eu7nJGOI32kpZLlWYdZdkZQkpD9OiYKdXmnq7vTQzvLVCDt5xsOxZTG28U+ewd3nBMsRPYIUWup
 7kEHEs3VjAq3XOnJOBuI/oEycgEuzAuK7dPYcbUemoXon9oeCd8LHf722hThMq3piGMxXWX959w
 HaVF4LVJKd/Sn2w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Call might_fault() in user_access_begin() so that lockdep sees the user
accesses that are done with the unsafe accessors.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 arch/arm64/include/asm/uaccess.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uaccess.h
index 9f5bd9c69c24..9f5472dd7e0c 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -415,6 +415,7 @@ static __must_check __always_inline bool user_access_begin(const void __user *pt
 {
 	if (unlikely(!access_ok(ptr,len)))
 		return 0;
+	might_fault();
 	uaccess_ttbr0_enable();
 	return 1;
 }

-- 
2.53.0

