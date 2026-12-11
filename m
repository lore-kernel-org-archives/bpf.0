Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968233;
	b=vhVQoLwKqOoEZ3A8cpG/UYDb/lsfk9/z86RspGAkCVHTMonISFzzbj8aPfd2qJVGv9mG
	 WeC7Ecv+Smdn3vCOTpQFSVYzg0ndh8uG8FmXKK6Xp/r0wLgZY43B6S4lWcVb++hxFNrft
	 Q6fiYhTxGstDG2aUI0f5URvV2xweNwepQmYY90ngZQ43q1l6A26ZVZ9B5aRp5AuYtsqT4
	 kdg0pWCs7AYkXxwiQMyl0Fmmy/62hH4mvo0kMTl1u6S2gq/EpfvNMoQ/9Flqx6p9BXe01
	 nHCm7LWQ3jUzA28CqTd3nPdE6KeITus78uAOz0RExveG2Qv8BM2mRzQm6VZe1M1x51g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=Ry5tx93tW/LM4Tcz7jgTSYsaWg/6MKRWna4HkvSwPTU=;
	b=5csEsSoXN/eXv73dIeb1NfLWiKp0Zrn/rTpMl2bJ2PzIjO5yS+Lu4uT8Bn8fqYMmPRH3
	 6NN8PNKwvuX6E5LAcgzlMrtGklRel0ZMNs03kyGCvkF9aIcIpCTrU7/Nn1Dsf2f2Qz/m3
	 BA8QhxHXtUiht60y5/bpjPBJGV16WNYGiquPzk7wqK7/R2t4ZNUBuL8Zhk8GWRDPNlw8B
	 Ns7cGtXUY5pItoLdUcs8BwapBCVkQcuhDTQy6sX5jnJ6bEQummgH2/IHaxfq1vIKYKkDL
	 CIlg15sLUUpOQgF0VhNgHWWscyU/TTXg2DAe0yyedr08dLZQ+Ma1SBu5bbsIqdkeRDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQJk4pVn;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74C6606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQJk4pVn
Received: by mail-oo2-f9.google.com with SMTP id 46e09a7af769-8644561c828so94665a34.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968231; x=1797573031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ry5tx93tW/LM4Tcz7jgTSYsaWg/6MKRWna4HkvSwPTU=;
        b=jQJk4pVnhRDnG9961t780cQNfL6jbQ4AZ/PFbRBMqJnLW/9l5mPxJHd2v2T7FN3WCg
         WQvuX7DiDV5r9tbOJcCiq0U1Dt4Fz0v/QdiCPdhl/Z8JxNEcmaF8ZJD1S0jSyQOGxcOP
         26kWKJPnW54cvmo/j4+/LmxvN/xYpVf5tI9k7Uszlgfsb7UrcI1NhUsBRlyIGTFtY8GT
         mkylsN2QBS/DECSIGpos/gEtbB29CdYv6sKSWsLnGfmAtsRDeL2HtNrlHjWtTnZFi7Z6
         4tNkYWZiEkSA7eKgBiP4zS/oV8uWKr+taR1gYsTXNlrnCzCeyHYLSiFHssY2bivyBDvR
         HqLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968231; x=1797573031;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ry5tx93tW/LM4Tcz7jgTSYsaWg/6MKRWna4HkvSwPTU=;
        b=GMqI2HXV//hQvAA7BIxn/VNcc98xUazF6folX7Eq/cBrzgh/breV+bPta2JkMTKMdW
         3hrTfWxBJRKwoPkvXVv5tP0q/6+kzI8Cbzo9oIdpYpIOANBz2RKxXsJd2CFq91rZzaHX
         9eltAw1HbG5ljBeSx9B2u/xxmbu8jALDu/QhcI8Zhd4yBYZfYtpvInadWwydkFwB18Yp
         P+0tjD4AzCspvkp5XIOXfKExARjSCOizfs7WQGSTrDrpvIj0HOE5Rh49nqnZculQ2PkP
         oqGlYOH3nfc3zQBwdP/RjreTsgAFH00znl6KdE24npTzt1+s8J3WuP06mKVpPnW95VPZ
         HM6g==
X-Gm-Message-State: APuU4Z+ebDS9sYWn7wvQJqGebw+9XlNnWXs2TjhgJS/NqOuPowt+mtIh
	A2zaLUcoztIG5TgGeuRMpoPGLEDVEsMBksyHg61FlEiQ/yNELB4wWm8EaZTp9jqs
X-Gm-Gg: AZFdTZfLmFlNmumAbU039KhpmRlc59Or5lEjiMfRtghVnaYbLvP5dqjdJdF+8Wu1AcZ
	Wwhv7t3nki33ZsZiFv93PljQM9UXGViaPPjMEST9ACmxGEK8rFpZwxmLZRlPioE6Cj+Hmlzm/Cw
	rkt5RvsESnct/YFnCpBF4XOwIImfUG3nhzonUcLxnLaRdhE1AN+4qdvZTdTybgu5XGmM7EhoeXr
	ShXp4O2yMh7J6MJ9EnQXDgtGmVQhHt/2npwmYCJ+tE4/D458MYYBx5wN0Grmc3lmCPtV19XYaH5
	XFpfb5A3YDY0YvafHg+PybAgP/6LY/j6MCHdwtxF4jQ5/KOK6RMPLZUcZmnnY+XuFcIm8plYSdk
	ryCwBPHH7y5lpTjWNYvrssV+AWL9bF9xrvCQlMO3h5OtgFx28tGOFkdXlXSaDc2P8CzzexJzoBJ
	L0yf6PJ25p2B3hJwt63lexf3uhsgseG4OM2WCBOTKgCspKUsvDjKnZqNfCc58QFA1CPW8OCiWAH
	9OiRVtN63jEsQkm5t41UgpXT6j+vZp7VZRjzdWGXlYWHv0sGdeuOmZf7KVfsQlXRs21diHsBGiA
	8b2zO0xH5V6VWaoW1YZGyw97vkvbHjVrYPRBUleyGeH/75UFU5UFvl5T6p+dE11GpW+ve36LFF5
	IImCu65PSACyvcLSiFJTMQMXdOO9wi0dZvMWwsPW6nwEu/nKMjdnKJPS27g==
X-Received: by 2002:a05:6830:3e03:b0:85e:f43c:48ac with SMTP id 46e09a7af769-8645bf51cf7mr2083865a34.17.1796968231550;
        Thu, 10 Dec 2026 21:50:31 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:49::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460876070sm695513a34.0.2026.12.10.21.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:50:30 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 00/12] Follow ups for cancellations
Date: Fri, 11 Dec 2026 06:50:15 +0100
Message-ID: <cover.1796968068.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1439; h=from:subject:message-id; bh=GGn/GDOzOhkJj0NLXwQjYkszDzggIkasuUsW8O8gePo=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVu6r6VodsGqJVJP3vyOUuC82LvVnjvC9Sqr94EocacH+RvT cxM6SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMBG9Qwz/VDcU+JkwrGGU/iIyj9Vr5q sC4web47O8Psk/r9se8JzRhJGhOYh5y9feg24dZ0tEn3t8uHfCr0P8uzJfiUtVWsrsrbq8AA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A bunch of miscellaneous fixups and improvements.

Kumar Kartikeya Dwivedi (12):
  bpf: Ask for a hand-over when a frame holds too much at a call
  bpf: Don't repeat a pass for a site that the main program keeps
  bpf: Let a landing pad read R0 after a void global subprog unwinds
  bpf: Keep R2 dead at a call of bpf_throw() that stands for the exit
  bpf: Log no limit after the error of a pass that went over its budget
  bpf: Keep the checked unwind labels of helpers for the whole load
  bpf: Do not blame a missing unwind label for every stuck callback
  bpf: Drop the unused state argument of sub_no_slots()
  bpf: Don't return a value that is thrown below the exception callback
  HID: bpf: Fail the operation when the kernel cancels a program
  selftests/bpf: Fix stack_arg may_goto test for JITs without unwinding
  bpf: Let a landing pad make 64 releases

 Documentation/bpf/verifier.rst                |  5 +-
 drivers/hid/bpf/hid_bpf_struct_ops.c          | 18 ++++
 include/linux/bpf_verifier.h                  | 34 ++++---
 kernel/bpf/liveness.c                         | 18 +++-
 kernel/bpf/pads.c                             | 98 +++++++++++--------
 kernel/bpf/verifier.c                         | 47 +++------
 .../selftests/bpf/progs/verifier_stack_arg.c  |  5 +-
 7 files changed, 131 insertions(+), 94 deletions(-)


base-commit: b44c1fbc3808f72bebf59bad1cc1a00594b7d715
-- 
2.53.1-Meta

