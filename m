Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968236;
	b=dLTlKkrRzEugS2fOKchew386GZLe62Q7xXuQkw3erA6tfp5vIX4haOVj4Iom9uyB/WMP
	 +VLh3eKGZaVC1X2GYgPbipC7Z/djv/TeXK/owdlYkas6tMtSUw9bOUZby+QYXDAUFW6HM
	 SmErQDCAfVHSouh8JO8nu7kUwhql9fbg0pPbDOY0/XhFPBdHarCGjtGpo0QDrLeb7aGoM
	 kyHmR+483hLaXvMkktJINW11H+HKZAkIiQCkl4eC834COg1WLsLUxiE4HCN5dkNIE/tsm
	 kfQ1keYO+eLMXaVa8ATMtl0lpBDteeMMM1eALMl8TcFh7Y3bSE3rJXcxyFdSI5p8GLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=2ylgeHe+jRSCvjZi5MLzeRZFUnT54dqT6mt09u/PNJk=;
	b=s6eVRW6exXTVXHKa8Fb5eh4GkX2IIu8cOVCqCWlRhA1OiA619UhSDzx2cjh3wAcAszw6
	 DtaW5fdZLB5QC6qbBmpyEYXEQ8zu+NAsrovfoPxN869vGBEWJd/PGF/syRHSElmTnNfyw
	 vjShSuJqbZ4OaWty/N29NU3Ej8e63po/2qxWr1pfZg/rNathOSJ5NXt+gQY7j9kbU36Cy
	 SEP2X0POYztZLt2r2UbafcCx37xCxXYbTwEVahmftbA6Kj9a0fg9NXUmnSaqnFgSVrJ2G
	 3ORs6R6awriKRt9o1Moh7X6xAP5Jk/YHvaxK2B/gtZeR3NOlRbMBk8onWLHf9WTqm5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmpAT2dz;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA56606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA56606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmpAT2dz
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-860f0ac44a9so256605a34.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968235; x=1797573035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ylgeHe+jRSCvjZi5MLzeRZFUnT54dqT6mt09u/PNJk=;
        b=QmpAT2dzY2NUShg628/oTb2Zf8B9BA9wKCQztloVQMeXdfS+YbGpxPb/9zI3PBb6ai
         8iQlGHnuWsB+KHfDExznQpy4uZp6KQnIf2VTySleLdFEEsJalnb5w0nKNEFHIgKIAqMn
         dOQaVMPxqXBJ/i3p3Vv46UteyIJVmCcpnVV9jraPA5EGxgQXqSWeS0DKttj9TjNDu/2m
         yG4Fly/uZmxtKL8zQZiDvs/4r2TQeUbIGw514+33a+muh5lqHJ6cL+0v9MUdHN+RjRCF
         7uFquEKoRXhF/PXkWnchTThqSDAHLuGfvom3tjhjDYCkK/8QyJqQf8fgTf2qulvhK3bP
         CDmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968235; x=1797573035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2ylgeHe+jRSCvjZi5MLzeRZFUnT54dqT6mt09u/PNJk=;
        b=CsJPbxtx0339tj5MM9rFHq40Oesh0uBBfR+kIQT/FkVCpWPsgOX6kowXb+OPIZV6Lm
         4a+r3zfL5415Bg6R7L/f39YvYt4MTib4TqhNN6XhmfeJSRLGS0RRcVJNLOT7RN4wFXTO
         /3vLpu16OB/przGEclQXUtBD9ZTismIWvoKTTh1sLJjYicoVfNPYupVx0tXC97uR2cZZ
         CeOZr++uFQRw7o9U9RbDA5vNfjxg18jylIjja70BCYedJljf2ISVVABZWOhzHhzacKDL
         XRn4cRT+NpE5pCALrN+sr82Q35aekvDTi4MLXegGa1HVmEJP+1RLlW5YrVTUnTKibbFi
         yRCQ==
X-Gm-Message-State: APuU4Z9i5aN80QHGfpCQUR+Wi8YZrb6ie68AwfcnmI/TIsVvRKYFTfhz
	9MI5wNT/r1xXDgbpBpuAGnCU/5U+OSaEW9zLOe6kYFmdMnoPdkw/yE9zrBt7bghX/Tw=
X-Gm-Gg: AZFdTZchMItgad5OrWZ3qi5b8++4nev5zQZoru1JueYFaa6rlsK9neH5KrWRX6N5oNi
	TRE9jtm6SbFcgPncpw74ZVm0+QmD0ox5gO1BAlqRJRie0x4lJb6fiHsQAxPy67SvmqQ+YnFqNuQ
	/qiqh19o+iklKC2HPP4nRsTACnVdFVf8JVgrSL5QuCB0TGG+hz9BL8COI/P5tP/PBbTrORqcgz9
	Ib09bonW6//ycDDy0cg32gmfWwiw5E8sIFyrJazTeSpSiIHF5/tZLmqFmNM+tUmUsfollzEbLkB
	cjWaX93VmPRRgEFTYmHLFr+mrAwtodA3J9x2fJ1O9QG8k6oIqGcKZREs5kQH7HPmhsTLVFUvozc
	pgP987IPLcgQmr/hNkv/vkVe4pp3gU5TW2kxwvlDgD+me36NVUi/wRG7IpsKwYgo1AfuQNgHul7
	82aqvROaZJ09rpBi1Y097LO0m2IT6puSdNptytmucMmcUAGVtKX/Ro2e/IGppQDj2g7I3UxzwKr
	hXBUeDIeZvFIIgVEr9JCFOgqSu1O23qU9pwCgliq2isU8C6MIhjZu5f7vlsemhz97RNnNnVgkpB
	jstsnR7Ipg5HaSjQHHeEbE4pZ7XTdHRwma/50XEKqCgjmOsHZIfuaFJ3pkbtJ1xLKofcs9BaIrv
	JRp366+4tKmFtEj3h1voP9pXW6Q2m2CytKMub
X-Received: by 2002:a05:6830:3149:b0:864:5334:70e7 with SMTP id 46e09a7af769-8645bff1976mr2133018a34.21.1796968234776;
        Thu, 10 Dec 2026 21:50:34 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:58::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460cd42f9sm667547a34.6.2026.12.10.21.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:50:33 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: BPF CI <bot+bpf-ci@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 01/12] bpf: Ask for a hand-over when a frame holds too much at a call
Date: Fri, 11 Dec 2026 06:50:16 +0100
Message-ID: <bc4323c2686c263da4552f092ce038f1b7a534a2.1796968068.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796968068.git.memxor@gmail.com>
References: <cover.1796968068.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4320; h=from:subject:message-id; bh=4JeUU36w4ba+mMI9AoAYkrF0Q6gu0LAxSUA/xLHuBDg=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVu6r/XPpKwsPXb5MyJPtp29kPDIrK3tXZTs8yWdB6pv1Ip1 JOh0lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCIOJxj+J5q1rxXs+MF0Vrb/p9WeCp 5Ynx5vva5jnDp8X0U7erK2M/wPcTkascvndlPT44vF7+NfrZi3W+tp0E2lFgPnzwmP7urwAgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A landing pad has at most eight releases (BPF_PAD_MAX_ENTS). A program
that holds nine references at a call is rejected, also when the callee
releases one of them and the caller keeps no copy of it:

    eight iterators in the stack
    t = bpf_task_from_pid(1);
    if (t)
            wait_and_release(t);    /* a loop, then bpf_task_release(t) */

    landing pad of call at 44: conflict: too much is held

With seven iterators the program loads. The pad of the call has no place
for t there, so wait_and_release() asks for its argument: from the next
pass on the call hands t over, the landing pads of the callee release
it, and the caller holds one reference less at the call.

With eight iterators visit_refs() ends at its count of what the frame
holds, with BPF_CONFLICT_TOO_MUCH. conflict_of_ref() does not take that
for a conflict about a reference, so note_causes() lets no callee ask
for an argument, and try_more() has nothing to try.

Make conflict_of_ref() return true for BPF_CONFLICT_TOO_MUCH. A frame
that is in more sections than a pad leaves has the same value today, and
no hand-over changes the sections of a frame: give that case a value of
its own, BPF_CONFLICT_TOO_MANY_SECTIONS, with the same text in the log.
A program that holds too much after the hand-over is rejected as before.

Fixes: 1ca549a0e11c ("bpf: Find at a site that a frame holds more than a landing pad releases")
Reported-by: BPF CI <bot+bpf-ci@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h | 1 +
 kernel/bpf/pads.c            | 8 ++++++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index afb6fb2ba7ef..682114eec65b 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -505,6 +505,7 @@ enum bpf_pad_conflict {
 	BPF_NO_CONFLICT,
 	BPF_CONFLICT_SECTIONS_DIFFER,
 	BPF_CONFLICT_TOO_MUCH,		/* one state holds more than a pad releases */
+	BPF_CONFLICT_TOO_MANY_SECTIONS,	/* one state is in more sections than a pad leaves */
 	BPF_CONFLICT_PLAN_FULL,		/* the states together hold more different things */
 	BPF_CONFLICT_SLOTS_FULL,	/* the function has more hidden slots than a pad releases */
 	BPF_CONFLICT_NO_RELEASE,
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 25455fd508d8..78ee643ac2d1 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -1469,7 +1469,7 @@ struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
 		nr = frame_sections(st, class);
 		out = sleeps ? caller_sections(st, class) : 0;
 		if (abs(nr) + 2 * out > BPF_PAD_MAX_SECTIONS)
-			plan->conflict = BPF_CONFLICT_TOO_MUCH;
+			plan->conflict = BPF_CONFLICT_TOO_MANY_SECTIONS;
 		else if (plan->visited && plan->sections[class] != nr)
 			plan->sections_differ |= BIT(class);
 		/* no hidden slot tells how many sections of its callers a frame is in */
@@ -2751,13 +2751,16 @@ static u8 plan_needs_slots(struct bpf_verifier_env *env, const struct bpf_pad_pl
 /*
  * Is the pad of @plan impossible because of a reference, BPF_PAD_GROUP_REFS: no location holds the
  * pointer, or nothing tells whether it is held? 'no_place' is always about a pointer. Otherwise the
- * reason is that of the first release at which settle_plan() stopped.
+ * reason is that of the first release at which settle_plan() stopped. A frame that holds more than
+ * a pad releases counts too: it holds one reference less if its call hands a pointer over.
  */
 static bool conflict_of_ref(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
 {
 	int i;
 
 	switch (plan->conflict) {
+	case BPF_CONFLICT_TOO_MUCH:
+		return true;
 	case BPF_CONFLICT_NO_PLACE:
 		return plan->no_place;
 	case BPF_CONFLICT_CALLER_SAVED:
@@ -3302,6 +3305,7 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 	static const char * const why[] = {
 		[BPF_CONFLICT_SECTIONS_DIFFER]	= "the number of sections differs",
 		[BPF_CONFLICT_TOO_MUCH]		= "too much is held",
+		[BPF_CONFLICT_TOO_MANY_SECTIONS] = "too much is held",
 		[BPF_CONFLICT_PLAN_FULL]	=
 			"the paths to the site hold more different things than a pad releases",
 		[BPF_CONFLICT_SLOTS_FULL]	=
-- 
2.53.1-Meta

