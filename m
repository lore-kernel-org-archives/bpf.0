Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327908;
	b=i/ByBeLUu8y0MWUxXEKFgVupscgklo7gUsMPOCRDZfMftO4DeyYJ7rfRdNJYSi/uj8ZQ
	 pofBAYHD3UXnXXzqekBikOLkGBeWy2uUpA7YFSJ8NLHxamhAaZHTIuHIhH9erxe4X+97b
	 s9SFbMORIdvUAdu3xeUNdHKM62g7n69G/xXCj7hSNnQNlVk3D16Fs2TsYEeOSzjAckv/V
	 94a7FTmLm7IepnSrcyyOpmBok18ElMopqq35BMe0aZYChpdeVCLMx94efcWjpVVgXM/b8
	 xldpzabCtARquSo6ZW5MYXoZ0NQ3QBEHNPVN6tUFTtdzcJoirEVTT77jFW02GdliGAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N4pBToUcdXn4fAN4bQ7kUnUaiQTAf+tS84+gb4t8m7Q=;
	b=iVnsn+6oy304hNevx1Viczd+wChwoKCCpyu1h71GWhpdfTiWbxzI9IpYa+FKQzsoB5YN
	 SGJuGQx+i3rUEN76CuAEIf8iBbzt3zWQhy5HEmKYTxBIQza55iGeSJHwzKMa1QKRtVEPh
	 C+OiXBTsGMGiCKuLaQ44r/kbtDZIKgfi7b4BGBZuachZubuJ1BT4eIy0NjmXmacANOBea
	 qRMkPTtm4RdOBmrcm83nrz+w2IdUNIznzL9x7X+SqbEtdlcq1dvU3pBI3OsVqFucAUbj3
	 c/ObT6+yaFt3iDejfOF0tdHYRAOQnR7vAYhwMeBFzVPukcSVoUoOHqleMPXBzePtuqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmM5ipmI;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A5B606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 19:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A5B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmM5ipmI
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0464dd6b6so2010715ad.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 11:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327907; x=1796932707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N4pBToUcdXn4fAN4bQ7kUnUaiQTAf+tS84+gb4t8m7Q=;
        b=FmM5ipmIz7r1OoNUqX/e5Q2qAE/zt7Zf5oXCK0ncvcUE5Q9a8AnojTYp65QD0p4xQB
         kiaZGOtXmMOmGZJ5RyguCJOh2lICyn7QDHpHAOgxDGpgSgttWAwlRhtQVcDxt+8SfJBw
         RJ0qCtQb6+dGMC/JVTN29Ed5G12fbF1e3/0IWPZ+Qdzagex8zQK3YXtEldsbAgHbu1FU
         JbsTYpyfGU6BdblP+A9YurmEV3lJpJ/bAj+ac3svcbYaYmXXMKqC6mDpfbbm771O4N+a
         OlumZU2nWeN4OoZfkB7kkYaiGiO+mAgx+pm0sfE04wrpj7lvWwNXH4y5t8Wr9nsA9dZb
         AauQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327907; x=1796932707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N4pBToUcdXn4fAN4bQ7kUnUaiQTAf+tS84+gb4t8m7Q=;
        b=WxbrV+uigl7WlF/C9toVgoK+yRCfvZ3cU0hClNRnYtYjhPw6rUOPbdzzeUi+io+ozw
         rtXG60h1nItiIG/MOK2kjdFxk21uqhcO7Qw+TXAPkMnlaD/JlisHV6nVHzhqPsKv+Wum
         db5bF9etHC2weEEMEuZAs9EJrl9MTFGeJwwEyHvFaeFT0j9uZNtH+VFNNsjcoZXLiJ1x
         x0X6paK2+W0Oy6IoBeXeVIXUIk1aDMyG+IQVBOFcP/Sckv6X1x6bDkNXi/lWISn/hPKz
         gfz7tOeREoH11qpXzfZU7gmhPl0/ttYr0umYdR/1ERJE+EHWTy92YKxG0LCko20yaq+K
         bHQA==
X-Gm-Message-State: APuU4Z+7ByTHp8sZ8ACweFwH3GnTh0y3UwcHlXsndTNy4Me1AbZgjhcP
	RkDGofP/0jpJtE7UuNCzLbXsmUJFrCpWsXdBO4bAegSGdEWwMdT3+BbRcJb6jQ==
X-Gm-Gg: AZFdTZcB/a5vEvTg3AvvAV8IpDt9pj98BIMyQjuXVjXRX94n3W+j6D6+p1Jw8m0QXjl
	p0kKUTHTxHN53DoxCKpoORmmjlE/H+JHzF+2igdNlDOkKQzvun2JNmuwUPW7gkRmqpSS/9uELC+
	H6wYYRD4PFuPDmJu/22pgGSZxkVY46tg6lZ2JVACsjyQuJ0UjDWyp/1EnsGDtNGNHcsDubvd0Eq
	otGGzFR582vEE/pgOCcDmhCGLSYXe5qJm5iK4Z+CLfYLt7qLb2ZfffKDaIaUZnm5/s5bvIKb4+5
	0YRBKfw0vJaWLRppcZrxUN8xobe7fAFvaZlq4kejM0KbbeDdC7ht924E3qE70vVD7waguVKS/j1
	XLFFz/rgeSkVIj7pwOxn377fANKWqJ4RWF29iaiSlQetv6jmy//Nt3C+ITKX9lqwLU0woLkyCWZ
	Xp23xZu3Jip2MNBaBJTQ19mjaq0izrO6OX7FGhy0PzVCLNoDu6OOqD0re87LWHJ+2ARTrxyGWmf
	KL8qT2rOv7TI1ezWw11vHG8jTBOfRP0XASz7WgbgjKu0/8oFeIFUuAtMwh/GlFOkO9XHYewhfZh
	Om+aQqI7dkQWH37gvUjT2w094kDHVOpLrSFcYxu7/C1+/TdAGkFjczPoqlrj/BLbW6sCqsMLHCc
	VlBoOD8jxtly6HvdyKTvhfwLtDI+j2aaDoX3EVs4Ui3K9/LkMNm1y87+VxxRwerVGz24OJyT7Dc
	UDLWvSI8v0vqwS+DXGS6w=
X-Received: by 2002:a17:902:cf04:b0:2f1:73d2:801 with SMTP id d9443c01a7336-2f173d20f8dmr82030145ad.29.1796327906788;
        Thu, 03 Dec 2026 11:58:26 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f13aa98101sm90518215ad.28.2026.12.03.11.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:26 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 0/4] bpf: Keep fewer states apart because of pointers
Date: Thu,  3 Dec 2026 19:58:19 +0000
Message-ID: <20261203195823.4058490-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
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

From: Alexei Starovoitov <ast@kernel.org>

Andrii reported [1] that wprof needs a global variable 'zero' in place of
the constant 0. The verifier accepts both, but 0 makes the handler of
sched_switch slower to verify. With 0 clang spills one more pointer. The
slot is dead, but the liveness of the stack keeps it, and it keeps states
apart. Patch 1 fixes that. Pointers to values of two maps multiply the
states again. Patch 3 joins them. Patch 2 lets bpf_dynptr_from_mem() take
the result.

wprof_task_switch, processed insns:

                    clang 20            clang 24
                 zero        0       zero        0
  before       174164   241778     314200   510629
  patch 1      127680   128858     145393   144076
  patch 3       92729    94077     112454   111659

The time goes from 250..750 ms to 135..185 ms.

1.46M programs of public projects, clang 14..23 and gcc 14..16: no verdict
changes, -0.8 % of insns, 109K programs go down, 24 go up by 2 % at most.
wprof -40 %, strobelight-libs -13 %, bpf-examples -10 %, Cilium -4 %,
katran -3 %.

[1] https://lore.kernel.org/bpf/CAEf4Bza2on4t-L8KnbK0hr5HjRgTJOZxnBY-roD+DMWJHzxOyw@mail.gmail.com/

Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Alexei Starovoitov (4):
  bpf: Keep the lowest offset of a stack pointer that moves up
  bpf: Let bpf_dynptr_from_mem() take memory that nothing invalidates
  bpf: Join pointers to values of two maps
  selftests/bpf: Test walks over the stack and joins of map values

 Documentation/bpf/verifier.rst                |   7 +-
 include/linux/bpf_verifier.h                  |  13 +
 include/uapi/linux/bpf.h                      |   3 +-
 kernel/bpf/join.c                             |  20 +-
 kernel/bpf/liveness.c                         |  73 ++++--
 kernel/bpf/precision.c                        |  23 +-
 kernel/bpf/states.c                           |  39 ++-
 kernel/bpf/verifier.c                         |  13 +-
 tools/include/uapi/linux/bpf.h                |   3 +-
 .../testing/selftests/bpf/progs/dynptr_fail.c |  19 ++
 .../selftests/bpf/progs/verifier_partition.c  | 248 +++++++++++++++++-
 11 files changed, 419 insertions(+), 42 deletions(-)


base-commit: 289cd43f93ed974660044caaaa19bfea14b1781c
-- 
2.55.0

