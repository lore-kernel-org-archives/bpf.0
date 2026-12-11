Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005047;
	b=UcSSEvbxlX/tZvdFKcqSL65t100XKi6Emc6xAiofsYQ0aFuhf7R5FSlust0OAz1RLAjy
	 vE3Nt8cz+cKpvyCA7yIUEUl6kEaBlyAUthVJmZ9E4ilyKguV28nxYLd/iLWyTvJ/EdLfa
	 kjzW3Dd7Ram/tAJNgUEbE7PnjZ0EX4gNskxSsrBAp1ux5j1dQKHBQfUorxkqDOqw3T/sO
	 T1Iil+33Nh2RIOjUok0Pv5jrYLW6IQqFrXyh+hLBLAqMX5nZkP5I+zqBl7A2XLe/s8QRS
	 xNRGgBWeL36qH3JSWdU1+kYKYcps/q6FEOspaUL5A5miNhMOEHmB3mho+AYteVC21mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=QfLgkoApgKHevmzqch2fGqR8MKnL8S7W/V8nE5Bpf3s=;
	b=Keo94woHiBSInSxoJxl+YvRLul+vkE2AvfbFvHy69UKgIb1tysyKzItSp/dn7Knvw3Y5
	 nL01qP01jIUmB2GTt6QpKtLR6/5WgnvCx8qC2eUXc9rxfIQHV7hpflQCh3gOprD/hcQz5
	 16RrBJjC/0mkgbB2WuBdKv30UoCKIAsXoSbOcG6BJCTIBFtylEgAGoScR1MtGQ26n53TX
	 Re/LAKPTKejFDWIQr3ChrWc29kEjTV7QRCQWVvNmWRoRHtGbaq674q/Y4lpQnnrsZHSMm
	 VxZKbiaCnbuFLfys39QFGRX17MmmyrkKcNeanl/QkLjNJNhd03qxKgMJiaSIa0jKj1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3bsBNX5;
	arc=none smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563B3606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 563B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3bsBNX5
Received: by mail-oo2-f3.google.com with SMTP id 006d021491bc7-71733a926edso131567eaf.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005046; x=1797609846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QfLgkoApgKHevmzqch2fGqR8MKnL8S7W/V8nE5Bpf3s=;
        b=o3bsBNX5pHGVFUxddiC4hfjasHakbNMe3q3blZHLbFQeOITcrCSE2W09bsrRXShdYA
         cLi1WiHusM3IAinul6vqiEYDpFI60y1UvWNLPBrveYg2mP+8gGb165JpI+8peSd1A537
         2uQmcJ3Eh0EeUjol3rdtHFgvm4cpo0I5gyrAw7sEt/j68F8VbgtJeeEto00K0tIN2ypl
         ngOaJONrqY4b2VJgiDV8z2nIi7n8ngnTwCEj8nRZUbbb70GkpOak/08U0ouWMdddvejv
         kTovHg9zdW6uY7b2+t/QrOgjrjZJohOuSiwAMC8UTdW5G4GazxXo8JMJDLSSX5xZkphK
         P1RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005046; x=1797609846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QfLgkoApgKHevmzqch2fGqR8MKnL8S7W/V8nE5Bpf3s=;
        b=QzL7q/ughPm0uW77fWjQc/xlkBWVacGL5himDGb2ZYUwHke7zTBv3P40wiG0qFLFr2
         FNcgkpICBwsFQyhVPSqV5j0cMqni/MRP1sG1XdSy6BmjSvUkFeDOydGzpagNF4PKI4E9
         JxImeDkEfPlVGk4U/Up78QGqc5Iza0Mt3zhQnn8N6Wm7gOhWHOBp2oqHNTVHOZ5w5cTH
         5QqwRz7jMH1CnvTtlGNhxTSwHLgZLZqDLdIGUgjvCqGn+TA0BHaefBOyvIRwFniv2gm8
         yWVLvNQoqaAjVXh38EXnYbB6ISYULSyr9twr2Gth4IZWYx8HXMeFtBDccOwZ42BFiFI8
         Psbw==
X-Gm-Message-State: APuU4Z/IH+l0oNBmGtg+X4C/3D6JdV+3XDtw/A8CCBnd27NeXljMaN45
	DIEuD7bpd1CYVHGiEvzbL3rjQBaCuosLHPJAMuNEiS/XdWGuwZFzAxGfDh7/L9FVj8Y=
X-Gm-Gg: AZFdTZer2CefIIHiW6v+V4R+aP+W61YH0gB8FijhwtzXkL3xCLWfdsosq03lQJXG9B3
	FKZtGG/jwQLU3W/8LBiibjJ/r+ivBSjoT9p9XPcSwzeUYB/1nnoLEdtpyyikQA4rXSMs67NLy8e
	RNniD1r+ylD/w3utu13Zo/fiMCzRWSRjPLvah0FsAqj+lgAwRe/zYZx2HWJrL1UQDbyYq1R5pk6
	uIQENTMVF9vI7bEbImQ2l0XJqTsl9ojYpyJiWStdW6dojlFTEqbRFhy/Q+kRUfyRm5YmoQattz1
	fdI1878Ma+pO+dcm/2sPItUdx13YfHOAcRx+uVlX57z6fU5z2IbU39NONIzSekMHe8ceyzwAxfI
	ROltwlIBqLG2YrIiDUll17jJ3gjIDlSulWZxuQCY5Zt5UFowUq0IrBe5718gm2BBi2D9H98K9zG
	mXARskU+xH8Nh60b8xtWOuBIqxmeGy+P5toFG5wOjCyuZysNVRmCbbcCrimYWGisxvf0FtWCtJd
	bpZpinzpaCWf7p3lwzAyqw+GDLdmGI3CQKUDOZWsgHwhQgpYCs8iVJv+dwkQXkCtyssSnk+JCg5
	/bCTjP9iSqDacqT3j5COkfdagL70y9x9rWkdC+MIDZPNdfTgzkrbI010H4XT6VlQmNBc322uMF+
	UiOkqgcpgdSApWLIORFAp4+6y6LgbRx1yF0vPDrNEwUxqry6CPDy7oV9QRPw=
X-Received: by 2002:a05:6820:1f81:b0:71b:d1db:4af6 with SMTP id 006d021491bc7-71c4cfb83b1mr1511003eaf.83.1797005046020;
        Fri, 11 Dec 2026 08:04:06 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:16::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4faddbdd7a2sm2355115fac.7.2026.12.11.08.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:04:04 -0800 (PST)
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
Subject: [PATCH bpf-next v2 05/11] bpf: Don't log a limit that a failed pass did not hit
Date: Fri, 11 Dec 2026 17:03:48 +0100
Message-ID: <94ce3108295172f31a49c09bd8f7a2e899721c1a.1796973424.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2510; h=from:subject:message-id; bh=VA8A2bJHfRSQA8fmk2rF6sagwS0CbzcvsIsmvQBYBRg=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVt6cWHglWuin1bEWW3+LWlyZE1q6qYHN549Mtq8JaB0z4I0 4Y11HaUsDGJcDLJiiiwl//cxGZ+o/B1ou4wbZg4rE8gQBi5OAZjIDzVGhlkhC++pa20X/1V+/dg+52 jVgHWTrlYwMvVf72h5dPneIxFGhnVCL02Tt7fPj3sjvm3J/JqNXp+8eern/bRKrc45Wiz1mwcA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

At log level 2, a pass that fails can end with a "too complex" line even
though the program is below the limit that the line reports:

  pass 1
  ...
  R4 !read_ok
  BPF program is too complex: cost 2630826 of 4520302, memory 59178 of
  271657168
  pass 2

The first error of a pass turns the log off and lowers the cost limit
for the rest of that pass. If the pass then goes over the lowered limit,
bpf_check_limits() sets over_limit and prints nothing. Once the pass is
done, check_funcs() turns the log back on and removes the limit of the
pass, and bpf_pads_note_causes() calls bpf_check_limits() once more.
That call finds over_limit still set and prints the line with the limit
of the whole load, which the cost has not reached. do_check_all() already
leaves out its own message about a limit for a pass that had an error.

A program that fails twice in pass 0 triggers it:

  r0 = *(u64 *)(r4 + 0)         <- on one branch, R4 is not set
  ...
  14 times: if (bit i of r8) { r6 += 1 << i; r7 += 1; }
  if r7 != 0 goto out
  r0 = *(u8 *)(map_value + r6)  <- fine if the values of r6 are kept apart

Pass 1 keeps the 1 << 14 values of r6 apart. It fails on the first read
again and then runs out of its budget.

Call bpf_check_limits() from bpf_pads_note_causes() only if the pass is
not over a limit already. It then reports what it is there for: the walk
in bpf_pads_note_causes() itself taking the load over its limit.

Fixes: 3cb2e97f646c ("bpf: Record why a callee is cancelled when its call gets no landing pad")
Reported-by: BPF CI <bot+bpf-ci@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/pads.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 78ee643ac2d1..95a3a86d1297 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -3764,8 +3764,12 @@ void bpf_pads_note_causes(struct bpf_verifier_env *env)
 			if (plan->failed || (plan->used && plan_rejects(env, plan)))
 				note_causes(env, i, plan);
 	note_causes_below(env);
-	/* The caller checks the limits before the next pass. This is for a load that ends here. */
-	bpf_check_limits(env);
+	/*
+	 * The caller checks the limits before the next pass. This is for a load that ends here. A
+	 * pass that went over a limit after its first error has that error in the log, not the limit.
+	 */
+	if (!env->over_limit)
+		bpf_check_limits(env);
 }
 
 /*
-- 
2.53.1-Meta

