Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573911;
	b=Wt9QnrIR3jTcBlhz0Rh7PSqMuit72PjC3SWDY20uL9z7OAFK/ylcJCMive0PL9Z4W0ns
	 ogW4xek4GtQpoYpr3D2SduSlJUG2jz7aneWy6LCeVtc1CFL8EQEQMwHE40la0BqSUkCP7
	 anEtqCZOpdO3xsW4DHtc9t3rIW/Rdl53sGQn6ggTD7GAbEBmiJVhCSxy8fv/k+IF8KI3o
	 IBWdXQN597Z5XxLcr1byWOUxFV3+ntAmwm9wbzhNVW041ZzF6Umvqj/S7ayYcKPWYCtSY
	 vQ7IuSbdRrzNtsAYSqI1IsiStJPf3ruEjZiYrqaDpBxAdduvyK4Op6tO8dxYVzl+M7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fc87qDMCNN/rgJXcf86LBsLCL+42jvvP87/G8QNw5+g=;
	b=TSl+b7oJNXb6S2hsQ8op/539W4wbO5iH4dABEbs0lSk9txMbGjBIYkHcJtiNwB68OzMM
	 xfd7BtN/732iBr7ze0lLGnL7OVqHAd5Zdxzxt43arf10RTz6572RyyjSkRdrgKq3gHWt3
	 Cr8XGtWLtL70wnjbx90XaUelEGwGdg5msiG2fNh+eftfpg6ElXIEtomfsEzL4XdoAKRNr
	 ZF6yA6XbawotikR5kush+VXMzsmJ26YC5ribPYExNx0Nb2mBOnQpTZzLfLH3ig6UfoDOY
	 GQqqRox4P56jaLw8h67KonM4Uzw/pWRwOLglMU/cOEDuMxi4WoBlpbKLMb2o4HOgqHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GmQD6qb/";
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90694606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 19:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90694606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmQD6qb/
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so7950715a12.2
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 11:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573910; x=1799178710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fc87qDMCNN/rgJXcf86LBsLCL+42jvvP87/G8QNw5+g=;
        b=GmQD6qb/w3UmJJZwrkCXdf4jh96OcsSDLuqJokzWKMDQqhYaFMIS/cu/bkKU52+hfO
         FN9RqsC0Ndb8otMcgHKQvG117wVChrx9ikQOS0G9VduU8G8QiPByeUm2oYaeCNqaJ8uh
         c468gEDoPtXF2ziksyq4wnrIg5xLiA31IMnqnYsZb6fL7j0uux2+iTSCoGPrYbM3AL4q
         l6w6bLtZ+xoK556Yk4fxnSSL9TBhJr98kInZdS71SepUbqNvSmFCKIvKIFbEMcCtrWJi
         wy09pcFKWhLgqPCCRjMV7tMu477YfTEvMwPsPE+Hyw64gFu3Zfug5aqnp3rfOjOj19CC
         GZmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573910; x=1799178710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fc87qDMCNN/rgJXcf86LBsLCL+42jvvP87/G8QNw5+g=;
        b=dk0H8RJgmjZos4zGfcaXCop0st4/IdhWQP8ru/w+vAsu8MCwM6BJB1P+cUivd+OUOc
         xIrqIz/8ANExKzlz2EoI1QLao7ow7TpQHTLsiTTPU8aM7SV9oBd988z7FnKvamL+m2Gr
         E2Fj7v3lwlW0efT5xtLP3wrDkdr/NAPTAcpr440npQzubgR3qVYuu7/Cxv0+9bn7KJSz
         T8A46B8obNRBk1zbcUZlVhRaSl5jbL8CO9wlSrZuzHeRWPtD70yRSjuOP3haCigXDhxt
         nXWRsNDFu/qdlWh0GbzwAiKLiq1MImhAeas7iYUJK0aWpWUgH5k9I6ZBDnGOzGly5Bho
         Hh6A==
X-Forwarded-Encrypted: i=1; AL+hErEV9yU8rGsM/PeDxDFrOBYo1RSPJ+tt3bDuodcfGcHb8X+00EzU1DrB3IuvNdIT/ygS5TI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyvelGOMtXhjSDUvIesNFo9FU/Gh6wcEKzZmjJbhxLFdsHVaiE
	bhHtHpJf2uivrN09qb2HYJNpikH1wwWNXUqZcRi7mgnytieu75a0xxBn
X-Gm-Gg: AZFdTZfdoTMsHh+QVFiba0/jCFqzhfAc8mfSf4WSh9OlIFAtGH83Ah3hetvrim08ioK
	dg72hI4kH4Y4h5iEHGv4SSabFYplgZZgUeTrg+ZB8ANKeVsdUcBuzdSyxfSe+xJ76oQXf6Js4Rn
	aU/3iM1sfK0wYFou4bFFAcD9lrt/YQz2pqXRjfkB24R5mQKsEVkPfx0bh6Fvy1tOzYqwPmoy8CE
	MifwU8HE/5+YyLwOXvdyrjcnwgdo7NHMyoWvCpRirejhsXJvGzQFk3XkbqLlDLmrMeW9JfBr7AQ
	zdeDAddt4QQqSI2miHbbeGr5qMkGhGk0jrJBqkNQHaOystipsVvJpWPZD0zk0K/dGu6RThzVAk4
	gmUtDuhz1mHVaWGvX356YZRIXAT06OHQvPH70sWbQ2e+aizNKhX/axQ7NmHqoxhzUi/DAE9gVDr
	YbcbJwNT2onkbUpHMPyOgoU1gt6KlSQxkIgCvYJukAvaVxgXAmPtVcEuXszHbd24Vmb6GJf3NCw
	RNOVhoAhoeCi+xcSFZXjJbOkr1W9HRLGRcjmB5V6YhKVYKs7zFpnaiGpq+Cm4h2t+kWDeLhxxX8
	FutIHxZdxJ9NxhPbokCD2WMzmggbf2snNXszrgB+VJWTOycTzdC7AF/l+XAAW333r24u6LKWdLT
	+XbVFMTz1PSgSxs1EUVtgoNy5wt41sn/8BwqU1x4af9VHg0k4Wvhgtc04GGxbDnGqdxMheo0p0P
	35meBBaWDT1AmZZGmDE+G8qmpbt/PTlC2LXPYI5Pio
X-Received: by 2002:a05:6402:2747:b0:6d5:e968:e11e with SMTP id 4fb4d7f45d1cf-6d5e968e2d1mr7846348a12.16.1798573909662;
        Tue, 29 Dec 2026 11:51:49 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36dba61c4sm6578157a12.10.2026.12.29.11.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:51:48 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: davem@davemloft.net,
	andreas@gaisler.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	sparclinux@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: Re: [PATCH bpf] sparc64, bpf: Do not count a NULL-slot tail call in the JIT
Date: Tue, 29 Dec 2026 22:51:41 +0300
Message-Id: <20261229195141.1153618-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229193418.1130257-1-utkuerol71@gmail.com>
References: <20261229193418.1130257-1-utkuerol71@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The note in the patch said it was only compile-tested.  I have since run
it under qemu-system-sparc64 (sun4u, sparc64_defconfig with modules
disabled), comparing the JIT against the interpreter with
BPF_PROG_TEST_RUN, three boots each with and without the patch:

  33 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, unfixed JIT 0xb2, fixed JIT 0xcc
  32 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, unfixed JIT 0xcc, fixed JIT 0xcc

An out-of-range index does not leak the counter either:

  33 out-of-range tail calls, then a valid tail call:
         interpreter 0xcc, unfixed JIT 0xcc, fixed JIT 0xcc

0xcc is the return value of the tail call target; 0xb2 means that the
tail call was refused and the caller fell through.

A chain of 40 programs, each tail-calling the next, stops after 33 tail
calls on the interpreter and on the JIT with and without the patch, so
the limit itself is unchanged.

The patch itself is unchanged.

This is emulation only; I have not tested it on real hardware.  The test
programs are available on request.

Utku
