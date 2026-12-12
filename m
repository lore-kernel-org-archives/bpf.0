Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034198;
	b=mxnI8D1ZSDfh6qfb/ysphHxiuY5AnBtHO1Jtvdb/lEsj7s1MHbYzGxJOkvBiWC6LMGvg
	 HAsCeQ1MM9t5Q5QkZQmZ2DwqZD0EOpVBr4Oe6hz44pmW8vYDmE8gZDmKz1nPDTQKjXdIp
	 xoH2DoDn/FFQIAB3vaRf8CNGuWXHXEdo4wkuBoDgif6YHoH7jwwnS5m5r+WFnETruEkad
	 4b3KgCin25YDk1hWQiUDciC+AcUAQFpnvmc6arKQ27ytlHUwAz1RKstaKTbZelE8BuN+7
	 Te22+AB1FsO9UMV6Rq3Hb+X7+o27/XuMIZTQ1R4v7fAYNzY+SVh1hCi2sPKhaD4mq3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=FlvtLYub+FVlneNsfnb/iUpACRT+W9qO+ZiphfbXo+Y=;
	b=LR+L1S1yJ/rZk3/BQy/MszuA1ATMoid/l0TK7zFcudl81oYbb5O0KRzDoRhCqjpzOVJU
	 fNHLiMYLVjSDaDPhnMxw/KcvBNIHAoGDMS6HvlIV1FgnmgDWbi+mrhXivxBTXwmu605Ys
	 pYh7JkNqqPXLUPCrdNUlgRFYG/6n4OzQCgSE1nKW72k6hh5nzADapjJcbvYMi021GATWu
	 uAdErD/EHQmYZZpP9jOLh7gaoyRdz43kB/w4u/9qM4ssTE0tWGT2qFqkNtWpw3hmVK2B0
	 oyzHxuIesCQhOLUCsSO42xPai6NvBuI4Qx+GPesg3g80UvXFQ+0YyyAddNPDD998pRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6thFXsA;
	arc=none smtp.remote-ip=74.125.231.195
Received: from mail-oi2-f3.google.com (mail-oi2-f3.google.com [74.125.231.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E841606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E841606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6thFXsA
Received: by mail-oi2-f3.google.com with SMTP id 5614622812f47-4af85d1cb34so173209b6e.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034197; x=1797638997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlvtLYub+FVlneNsfnb/iUpACRT+W9qO+ZiphfbXo+Y=;
        b=v6thFXsAfYRcE3QtYPivs26MmOtyJyAS3dyA4/C2k36WjwErDxIezDnTaY22J9Dfdt
         90ZHiy0GB+49m4+oTOTsRHJH+hakW2QgEeFw0RT3frJQlKln+PecpKi4iDgeAHeX5yeB
         +ztsjy57hj9tQohgqc1Z0O8g0TrZmaNklJkQSmlF6loPGmOSjmPDOC+70ElECA92kkJe
         GAyB2ce9QyosNsNmj9NW6KNRlX9OQnbIO4xECMQYmlGOMMSGYsXXPfrfZMYE5pvlXRfB
         VrnyWL+rOeYHZSjmLErmYwdFKBnlRrVYJG+76dGZNdoR//1pt6HBeGdjvZ764yvPKMr1
         N+QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034197; x=1797638997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FlvtLYub+FVlneNsfnb/iUpACRT+W9qO+ZiphfbXo+Y=;
        b=h/wfWc+7eitLkZQV8v8uBDWuGzAOmDSs/S3osOPi/yMZX841X+Cbt12SmZ6LwJkbda
         iaqMKHQVjXM7DIcXHj90P1G7l5tLqnWsvX/k81+HW9QhYCRniiA6Tlalo0tt+XyrkBse
         CZXe4jroxHkW2lb1SmlcCM/+zojY5QhbI81MYxhyF7Uh747rQAUn/YJTl+rlc8RnoaFx
         IybdqgA+7bccuY+b1O3uK0sZWvFkEPo/raxdqClZdqBuWYrDhlNR8YBQhVuKL868s4IU
         6a1hqpujgIkpBP7sB5GQ4JM39J8zieNkkxnTEBqWAIbI+W5u6BdGyMKjHNXlmJbm/Mm1
         FPEA==
X-Gm-Message-State: AB4q+uFh9JqHQXAg2h07Kvk1uJSZXxnxpA8Y3cOsRbzmpM7LpskbNLIO
	5YoT7VC5s2Y8cmZD+nD2W5Drf0EhibrUV+622kvtt5dhhK+8mvYeZMbV0ERsrPMZR/Q=
X-Gm-Gg: AZFdTZebhO+ncVHN/egFlE8jbMLwZkWeqvmXXg10+hio+W7H4cVXwz5PQN61rxk8ror
	zojeyNGmhWQdOfztw3FyViS3RiWFERp1/RFbM7cRjBkhOk65MKWMnDm5pV+OCSySdw62Wh/S/MG
	rqBIMrwBN/8eoLflMs/QxYphxuA5ZTcsMTnKpxuGzU29K7GPYbnbNiXZDuNkcJw98VtC0gn0tMs
	Pz/ByGdgtweA3DW3XXtLnhi+H5dWrH5bnNf4dNuBXMRZyviLzLfIMZnUYK1RkZrMxdUblTHhJfV
	zSmnQZYlLJM1zKpxxqC5kml59XG+H+CcIWJD8sqntjEpA5XExQ7faJnE3EszGtmu1d9Q1s5udRu
	RqFl5dM+UMiF4If/HwqjUYD45Pqh9ZaTtfKJnQ3d7alSJBDBl1nnpiRKBLVzJN6wLj2zOFGS5yH
	nsHvG/USgsgoiiMlhYm3F2amktU0E/Nvwj6afjcKHp5770kXQ0Ml6QwcSTQlEumld6UXoo/bxdo
	ZoourZcCFnQJ64GENAWCWJ7kP3qjEMr1+g28lgEhKBBNtaNcMosyB7TrjC+UNh2CDDadunkOWMv
	kz/QxrEuRHn6VzP7vrULbH2ZZ8UaE4xXuRyI4pbW4eRfA82OKy7bNftYjWjc1Lm4HqE90yStz1H
	aHAs01vNrAbJYzth9Oay23L1U8hnwU3mIaxop
X-Received: by 2002:a05:6808:f0f:b0:575:39f9:df8b with SMTP id 5614622812f47-57fe1e24785mr700409b6e.1.1797034197115;
        Fri, 11 Dec 2026 16:09:57 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71bb1e5sm108955b6e.13.2026.12.11.16.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:09:55 -0800 (PST)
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
Subject: [PATCH bpf-next v3 02/12] bpf: Mark R0 as a scalar after a void global subprog unwinds
Date: Sat, 12 Dec 2026 01:09:36 +0100
Message-ID: <2de43149ae0e4a2f4ae036932cdffd38902701a5.1797033492.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797033492.git.memxor@gmail.com>
References: <cover.1797033492.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2268; h=from:subject:message-id; bh=89ayJN8bi+qWI6ai3vwQL/Kq4mFXdlE+MHsy4bXcac4=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVumT6RrQsC1fA5f3n8f+Las1vyStEvdYoZA9o0pV6cF/9R+ ZL21o5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABMp/M/IsD8sPEN680FzYSZ2PR2rn7 s/pn060H6zlCetUWeTd+XJTob/MXt/Cexlc50pea26QtD/0d43USxhR1czn4sR8ZWPfXSJEwA=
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

