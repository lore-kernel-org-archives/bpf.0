Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005042;
	b=j0AKELgXl0fHxLtf0QW4Au8o77GJ8FZkTnnKt/I/03osMNIZ9rHHxbOo93w+Jv+xMMc0
	 D1yZ2vvp/imR25tY6vy5O5Qh9OShn69jIy9ln2CweF1TkWwMZ4PnGyVfCFvmYy4rRg53I
	 3SDpKxIGT5XyDIo60tknuvM8MyF6RBqAWsS3kHR7v+mcxqyQfgVf2qohWhn763ApHlefR
	 R2YeQCt8u77miTgnlWxSK5j7gmvR+CnlGmrQrTtMJhgs7liT6g+NBy3+L7Wy6Hwi1QuYm
	 uWqjktpBW6vu0yxFQqqRZg8cV38Si743Rzb6o5sADBxXVofvgTT3Q9tJ/l4YP8mMouA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=FlvtLYub+FVlneNsfnb/iUpACRT+W9qO+ZiphfbXo+Y=;
	b=vbzaAIIr2BcdsH1qX4LQ96/wec6Hze3504mgATPzSLQMPef4kQI2YPQtke7eGTPp2ppG
	 7EIlEBYzUKIPzqfnwc+Jaw8XLkCpGlPZY3+ul/+weLxPjZ/4Nop/LpARDQ2cC7KDnCP76
	 bFP4QhyJI33w0pGLa0Fi3qdhvhS8eg9LgtacGRh+1Tl1Rjpos2FPC93DZFCzJ2GAx/BAG
	 YqmR//TWfTobNK8T20pQTJk+oyaU8j+szvFUMg7Az2WuXLODLvi43EtcZgssiiFQ7gjyB
	 myDIxEzC6pK+0Bnz2XHKG7zIwgNn+U8q/Jh6PStLGtevR2kPXGIIwF0gijgEp2MN2+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVSh8x5j;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CF7606A32E
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77CF7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVSh8x5j
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-862a5ac28e9so360049a34.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005041; x=1797609841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlvtLYub+FVlneNsfnb/iUpACRT+W9qO+ZiphfbXo+Y=;
        b=pVSh8x5jqWzQk+w9Lk+Ie6mv9bqe8i0PJfK+Ioj93fIFc9RlqhZVWw0C3GuSCFhzhc
         RAS6XsfNyEvWgTylq5d0lDDHMbY/Gt/j84+8ri0kTyTjdOW3jbDuPbzbB3rp2n+SvGSo
         lr//BBoFkQkiHoEpoI0uyMVB2m+Md0E2i2nIwEj3yl+PjnEPlPWc46WrpVdyhY6GPgS8
         vWWWcTb2wGU7e0ESLleD35W9YDv6plTe4HqZau9M//lO5hqT+QAzPJ53OHzD1tD1zUGP
         feL3Yeagz7z25GYlK0p9vAMBP+Yd3VQpY/eXzackra/Udd185Ljl9UF+G8DELo7SWRLx
         QqkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005041; x=1797609841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FlvtLYub+FVlneNsfnb/iUpACRT+W9qO+ZiphfbXo+Y=;
        b=wNMb//kytu6RC6t2Ci3hd4kW7uZZl9nry89bF5A+luk9K9ST9pddDSICfkAjPBPBXj
         byBLDpoTNO0QZQ/sW5KeFfB3A7+yXHadXLUp8RSDjdd+IsZzJDmHSn7D6HYxnfcmZKIx
         YNvjYVMvzym9tmgs2ASChi6Vh69JHY5xGMmr3bbERLjAbJ7zw6IWdE3woAv0xjZbEnIx
         UR0mBUlT2bL1dqzAGr5Q/9QsRU+9ZuQ65E27hgDSUSltLWJ0sJzY3K9jwm64gxmnVMLi
         e3LSojnTdnLUNgCxKtAsG1mB8sCs3C76/E+uD0dyAlj5nDJPsXYffdOlFNdVOti3WW1M
         Wdnw==
X-Gm-Message-State: APuU4Z+G6aMTdFyRbcx29c/1l/3fYzjCLr9osEPR47fYCtYL3X7vI5Fk
	dQuHfaDNBjs10gF2vLFLTcuCjDZLXVH5wPOmuOPagCqjbFIuQsUpLlirUoJNkA6L+Wk=
X-Gm-Gg: AZFdTZczngfKrfb1RNByvS3CCRMP43W9AkjU6TtHdmez7olcNEN1zJB2QSAtUYCZjCF
	FXqnbZX1jFqrTysL58EnPOb6/ksnl+OcInZu/RMGegk92CxMLJh9PLnVZaIde7Gg1h59cu6M63N
	zl01Ec3v6gT+CN6i9CBkcJI3KpTOsLuo47BKIS/Fw00QyOc90lcjhK/hrqEideZ0MI8FwlJVy3H
	f+sUkjx8Nb2AS0d/EJPbYsZ85REx71VX1xf7IflkAZHzEyd8qgH/kAWU/Uh6bNi8y32e0wBZX0s
	j7Oz/ZkmiAdt6KXA5/XLvH3zZv7Ohsya8D2ckgCYa38fZSmMPZNsWvMJToRPN902OhUkwaqkv7g
	uLWEKQJEPuVLWIt0ZF/W//UKWnVYzjUQYyHB1tHZLOB7wCpiyrIHcdDhv3Iz8SBTBcniFxOZhfF
	YKP0zpOLkU4nRjKBBvkHUno7N4pUTRWOo9Z1y527Li5DUcaLypNdFY4YRfH7UuQB0iaDaP/2XLc
	clx/XC43YPbngrXIqvTEE2hGK0cdzQ0IqmUcg4v04lxUsfeqwCLg5RKipaIb56rAiOf8BBiYwsk
	HQVQRAR0xkM5wApTU90nA9uIgRTUHbR+VDS2I4k7UrDHnHQgbARCwSH2S+/jvIY25k2KADTnf4S
	juO4DDGUI9vsebwi2Df21vK4OxqRnAouq0LmK
X-Received: by 2002:a05:6830:314b:b0:862:9239:b5f4 with SMTP id 46e09a7af769-8645bf9765dmr3497491a34.28.1797005041342;
        Fri, 11 Dec 2026 08:04:01 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:6::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460cd24f9sm1729497a34.5.2026.12.11.08.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:04:00 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v2 03/11] bpf: Mark R0 as a scalar after a void global subprog unwinds
Date: Fri, 11 Dec 2026 17:03:46 +0100
Message-ID: <e5b34856a96011b31be49f6b4661c7697df31cc2.1796973424.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796973424.git.memxor@gmail.com>
References: <cover.1796973424.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2268; h=from:subject:message-id; bh=89ayJN8bi+qWI6ai3vwQL/Kq4mFXdlE+MHsy4bXcac4=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVt6ccHbolqVicdKD+0qDnnd9zX4X/bq/TO5/rfeit3/9LzO Ydv3HaUsDGJcDLJiiiwl//cxGZ+o/B1ou4wbZg4rE8gQBi5OAZgIrzzD/5j/OoUtiU+TdLoZgxn2C0 3n+vJZc4VHVH7Kfu55dWWs7xgZrgXaGWfOnXfAXaJj7R+zp5Kcjx5wubNZ53LG8E9MyZ7KCAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

When a global subprog leaves with unwind_exit, the landing pad at the
unwind_goto of its caller may read R0. If the subprog returns void and
the program does not call bpf_throw(), the verifier rejects that read:

    void g(void)              main:
      r0 = 5                    call g
      unwind_exit               unwind_goto pad
                                r0 = 0
                                exit
                           pad: r0 += 10
                                exit

    4: (07) r0 += 10
    R0 !read_ok

The same happens with a static function in between that has no
unwind_goto, because the landing pad that the verifier adds there passes
R0 on.

R0 holds a scalar at that point. The verifier checks this at the
unwind_exit of a global subprog, also for one that returns void, and
Documentation/bpf/verifier.rst says that the callers of a global
function see a scalar. But check_func_call() marks R0 in the state that
it pushes for the unwinding path only when the program has bpf_throw().
Otherwise R0 stays uninitialized after a call to a void function.

Mark R0 as an unknown scalar in every program. The state that is pushed
for a cancellation gets the mark as well, which is harmless: without
bpf_throw() the pad after the call sets R0 itself.

Fixes: e935c59c3ff1 ("bpf: Let landing pads pass on the value of unwind_exit")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/verifier.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index fc5015bbf18f..cbaae1a444c0 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12706,9 +12706,7 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 				return PTR_ERR(branch);
 			branch->unwound = bpf_unwound_mark(kernel, false);
 			/* R0 has the value of the unwinding, also after a void function. */
-			if (env->has_throw)
-				mark_reg_unknown(env, branch->frame[branch->curframe]->regs,
-						 BPF_REG_0);
+			mark_reg_unknown(env, branch->frame[branch->curframe]->regs, BPF_REG_0);
 		}
 
 		/* continue with next insn after call */
-- 
2.53.1-Meta

