Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273545;
	b=RBN1yHBE5GZFsv/d3lqP0eDg76W3uulGtZ+r6U3GSlLJ/Ifj+YPTdMwp3T30eISV1stC
	 RyPfYRwOnpTbTW4fDj17z/HtJsF4eEq0fy86wxgN6CDDEO9rf79Bg8oszapglT17MkPBJ
	 qADzJOk34L9ESqrM1hVfRrqtARLP1eDySSvHowNXfH0Ur72b96LG001X4mjWwuUvCZMUh
	 /tWxswoqQAP0FfoDKhfXM7YCcICC4bXmpxajI5kHICwNqtzOoD30Oy3Ot1cgYbSQJjUSf
	 Ako+0mR5dIhk65JgIFp/BlQ29SoSt9N06USqHk/Ovdlj+mPsud7G/t5ihC4FMNQ48RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273545;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DMnOm0my1ivJ9zNJwFS00pmClgJ4WhxjSgo8rFOss6U=;
	b=QLA9bS19amGvK67TwUCG0HNJRzRQ+57YRdECgzAF8cvqIgKAwWMCD+HoRYwpOhcMbTYr
	 PJ/solw7mMJB4PwI/8kt3qzqtgKRZn3CKliWP9WFW2fz6a0RL5wehtEwafv8j6NN5ebMN
	 LCXw0reM0oOMgl85JKWqI/t8DcmI6A+2w+HX6jl2NdSzOG4zpye8JJ0SKLLXBbWQSVoOe
	 XbpA7wWTAIZQWdWqKp6EwEOM59YjAcV/VkUEWNAzcPviJupym5zrtOjnhxU/SDPuJ1rhT
	 wBiVrGjAOX3Xbu5tvKoE6WyO7JVoVcQeufR5k//XVzmLfqXOfsSYJpfD1qpTqq/ShXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeVyYlhG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5988A606A31D;
	Mon, 14 Dec 2026 18:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeVyYlhG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488FA1F0156B;
	Mon, 14 Dec 2026 18:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273544;
	bh=DMnOm0my1ivJ9zNJwFS00pmClgJ4WhxjSgo8rFOss6U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CeVyYlhGWiynbTtwhplfdi5QDRuG5Xr684ijmq/eGmp7e4gz3PoR/U5Rp765hptYL
	 sMrEhYmhYsA5Fj//v3QazdwMuteNnfoQMdKPX/qQEB0N3UwMVP2udYS3okObwLNZBr
	 MLhoX3513G4G2PyMt8I2MHIW0I4Kpz32UDK5o4Ng+tg6iBXD3G7c1Ff2pn/2xydy/b
	 aDXCBxYAMEb4wEQ0gEzaK+6o45Z23Mdt5boqZ5fmRhFK33Ex01am8liWB7N37wmIB8
	 riid0FleIGcd2V/jPOemdZwAqXlAYrXWvyxmC9VuBMDaTa/IalpLRB5ctZ+P2doOKz
	 p1H3PNJPdYswg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:15 +0100
Subject: [PATCH RFC 02/10] x86/uaccess: add might_fault() to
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
Message-Id: <20261214-work-lockdep-nofault-v1-2-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1334; i=brauner@kernel.org;
 h=from:subject:message-id; bh=LlkFw82qdtg7lPRV5rhKaTqI44njAh1G3iqWRmOrxOM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDerSWlUf45ko6MFJy8cgisMr/1+/Is1UDmpT
 TNS+aSXdFSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3qwAKCRCOsFbVPuyx
 LQZlEADn0B9DlyoHql4BrPhsO6BycbNLNInQxcUf/EcVBvRzvavmKrqym7lqYMD8K3jEOTNiuv0
 ULIipe73rYSt1GbKbksEa/rW+5x9aXZYABZ7WtXroPBMc+x4l1kNGUGK1Hza+FNr4p7mTvNPpdQ
 8SV8yxkkad0Fiku3liONKp6n6DkZo1JKuWJROz5kehhv2TCmAT1khlBsd1WNeLfNY1139ARbRRe
 h1wm12VgfNeib8jinmV9PQj9oTxi2wNNMUfFvRAgEcrTys5UWyQSCIspluWP2P6gBf05xKYQFrz
 a8+BKq1wSZVQKUzlJJ1/LuPunBo09SwXzRFvpMP7pBWdJ1pXi+VPAyq3E0jBiNMLHelqrrODZ2z
 VA6FXBWa4V2he41x7GgTF4Ko7nDftyF/Friq8c1sQGiZgaWJ/IbO/v2LzNTjPsywcBjsEU66RU2
 iV9gcWKvBX1jE9DnNKMIJpQPTHRODFjutEVkqWFHGKnaR+EbqVKYE2V8oyWuV0/DMhMPZCIawBk
 QUhSPYsaG0zF0MZYfebyW3lz8t0wOgDDcuGMTKGITq5DuhCzgyhI75M8RnXIhnpcWmr6sIqn9Kl
 Hf5pEsMrt4U5f1HVZTsdf1LYbqGm2fhadM+qjZ5nHV0wGQdyhR90uUhLUyaOrDMqGHYTqcw3WAF
 TBFCvgpYD2SwR9g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Call might_fault() in user_access_begin() and in
masked_user_access_begin() so that lockdep sees the user accesses that
are done with the unsafe accessors. It has to happen before user access
is enabled.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 arch/x86/include/asm/uaccess.h    | 1 +
 arch/x86/include/asm/uaccess_64.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/arch/x86/include/asm/uaccess.h b/arch/x86/include/asm/uaccess.h
index f4700ad6b5ec..d876982d3de8 100644
--- a/arch/x86/include/asm/uaccess.h
+++ b/arch/x86/include/asm/uaccess.h
@@ -465,6 +465,7 @@ static __must_check __always_inline bool user_access_begin(const void __user *pt
 {
 	if (unlikely(!access_ok(ptr,len)))
 		return 0;
+	might_fault();
 	__uaccess_begin_nospec();
 	return 1;
 }
diff --git a/arch/x86/include/asm/uaccess_64.h b/arch/x86/include/asm/uaccess_64.h
index 20de34cc9aa6..39bfa2fb2587 100644
--- a/arch/x86/include/asm/uaccess_64.h
+++ b/arch/x86/include/asm/uaccess_64.h
@@ -74,6 +74,7 @@ static inline void __user *mask_user_address(const void __user *ptr)
 #define masked_user_access_begin(x) ({				\
 	auto __masked_ptr = (x);				\
 	__masked_ptr = mask_user_address(__masked_ptr);		\
+	might_fault();						\
 	__uaccess_begin(); __masked_ptr; })
 
 /*

-- 
2.53.0

