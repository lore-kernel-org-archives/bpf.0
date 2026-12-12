Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034193;
	b=a2/maJ0nsfo41X10kX5uLHvBQ5gifnUofO9zoDyjptUAbR/Qk1eUbXRG1Z99eigaj/wO
	 8FLEeIX44qTAOvcRZADlOFchTFS6nWV1+eDOawfOWgbHLnBm04FeVg2Ajh5euFyN7m+sP
	 BGNEUH+NxAzDvDqdIYED8NDR3a8IA0qIUsPnR08MHUU9kTrM8q6yc69SWU1osD67MkqZq
	 NvtjrH0+4kqRG4k9mioIhIiOQjFrYzCePnLiexmCdu8J+e5mjQAB4R6gb0fsNVTL3VAwc
	 3yHlUoCQzJLJOUTmEAsdfPei/P0mHwyfIlcVzj4cLBH/jI3kIG6ViWrV7Ps23uQx9LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=Z4lLEBRCBZTmChMSvT1ZelvYvbsp9bOhRj6565uZ0jE=;
	b=KCXvHf571yvzYShz2+ISSXaoPWQ3PdgcxEahjTpJlcjVnr4FZrGja4FZT9EIBcff1ADP
	 g7H4w/XuV5EZqagPbXTPAmeKLfxqn1fTpwcANf/zN/9IoZgwSJgKfrJXIwnNgw1+DCry/
	 Rug4FP2p2wvMA2xeJxjVnfH4lU6Tx6EXB7/wVzcDJGCPQmpDZln7B1pah63EPhR7GAG8h
	 1aBYy75G5BQPl/CjXDXauD+wOqhiOBkh5/I7iXIq7Yx5quOP65ETB0E6/ZW6EmTkeLnX7
	 f2FeLF8j1Sv1HH/dTu6THnZyk54uAwF8XQBkHlaf3mk959kVZkdkdLdiwRZQMQ6LNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BuuFg7Qu;
	arc=none smtp.remote-ip=74.125.231.198
Received: from mail-oi2-f6.google.com (mail-oi2-f6.google.com [74.125.231.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDDE606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDDE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BuuFg7Qu
Received: by mail-oi2-f6.google.com with SMTP id 5614622812f47-545a4fb8d5dso622148b6e.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034192; x=1797638992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z4lLEBRCBZTmChMSvT1ZelvYvbsp9bOhRj6565uZ0jE=;
        b=BuuFg7QuKNwvjpnzTrE/IdIG/H4LprAMtoVqFTLuBkT0TNni198f+HqT0pREDkW7AV
         o+Ke92C6+U8c2+z5lB/keg+lT+gsQojmgh3IPznzl0Lpx7RaHxNlgEC2Pe9pWKcWZESI
         /wHvutEOejS6v2Qut3lCbu8XmyNOFxIyRrVQA1vkQ2mQ4IEDfaehXaKBBf7E8dSC1Bq5
         wFb6+Da4Ewg40dVoMGK2dZ6Pt8KAd0tmVsUv4m33S3A8lxwAG51yqIXsQbuRPNCx7tqU
         N7VuYn5W1Z8zH5UCGFU7oMZuJUPyz2AWeq1nPMgtlBVNWTKMSZcvwW48HNYFaDuflsYH
         Uj2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034192; x=1797638992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4lLEBRCBZTmChMSvT1ZelvYvbsp9bOhRj6565uZ0jE=;
        b=iXfN6GwmJ/6k8R63ApYIpYktcPDRmk5eyx8KEp007WBBZzt5jROppbqDBCeOs62nC6
         WC8CKrJ4S57hSBhCRwk4HiJetAh+hspDupGRSdYkeFiqcxK3ebPNXB1CpFcyVdm6DAOt
         079unDGd79mMUgGjP8h+b5bLv8CD0MvdwPWv51uBFPQskJK67U0BGurmZestRVVPi29Z
         Exm5uf1TsYxoRLCbVZlBZ4175DJ7lRMG2RF/FCaUGQm+QY6S1h/0XlFpGEEj1a0SV+GI
         zvx5ziBn4ygJx9/plbOnXlynpWc1jthhyHGGNd80h8FlKSdst3oJVbpFctVM/HoTgR4n
         Mocg==
X-Gm-Message-State: APuU4Z92whTz91KmeKUp6EEm/EaD0NVHDynAiouwNoStFsvIywNZkQLM
	NLDaJfzVCyKfEeZ8/GvFA2XGNnUZvljo5e2nwtSR3RjtRZfGIC61iujPS9DuUXDDGxo=
X-Gm-Gg: AZFdTZf9IwIhIsqUneSm06mNT3lWlhv5gNPOIyJBfHfyUtIEUglSQcQsFw48NIrifEv
	hObQGlzxVukuQyk8a6gHI2ErTCBZWmlQ6h3pMsdudEESIWijkGcK5LPXoLQSDrdSDXAt0VfYoyF
	wEaSR7rY9ERib2g0DJ01Tz5ay92veVr/oFP/lFawmjKsvl5Io6E06uD0SdWDN2ffZFhJlpGKRIU
	msMPMzzRiiX/xvahppHseCRg/xeKWj8VSjygZLYWy0m2LDzOO8dNcR6G2UksksVjMO+ZeLt5ykK
	5VJ69i0nplgfMw5yo7DINzCb4fCOWpAi0BQ+84q5ptomNMh7E1a5YPPI2z+4NjQ7GRuA2qDJB4G
	2TDHGd8SLlEu0XGSVDayZEVHf92ElynqG5UCRiFlcSeby7W9y+NT4YU8G5zcqvhygcvw+V5esmV
	uiXeQwiSMKRDi7mm98VFX0aVFikPRRq/AjO4fJB1bMcDv0/u0FeAmQQZGtmz/mTmIPTq/cXAsdj
	NBHVEr0SAwyMf7k1X6SM5731EmnN4QjIq3oQn3MSS+FR5F3lkdzKqFkEH+KRT5YZTsskmXlkKI7
	/qRBA3IoQntovn7ZhxM4Ic8R62yUIE0IIYq64RhCYXluyc92GmNZUQtcxZjAM23OEoHarHYyVSK
	Ms7Zl6+sL2fK27kQrC5X59l+b9YXv08yEDmPrcw==
X-Received: by 2002:a05:6808:6710:b0:574:54c:4e08 with SMTP id 5614622812f47-57fc63615c4mr5212604b6e.64.1797034191658;
        Fri, 11 Dec 2026 16:09:51 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:50::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71bb1e5sm108811b6e.13.2026.12.11.16.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:09:50 -0800 (PST)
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
Subject: [PATCH bpf-next v3 00/12] Follow ups for cancellations
Date: Sat, 12 Dec 2026 01:09:34 +0100
Message-ID: <cover.1797033492.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2921; h=from:subject:message-id; bh=TdC9nFWfxj6opaHMjM3Zo6vWFF1scf6FWwZpN6C4fg0=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVumT8TDxvwfp6bntSM9D5ZvbrV3mpw4d/EsA9ZYm4CNJl+i Uuw6SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMBFRS0aGr/ODti3coFsxrSjIl2H6Mw 05w39aclmmAXNf7TD0+vKYieGfpovgww8d9lu/TC40EiuI/LZY4kvRqhex54raDjOvXJDFDwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A bunch of miscellaneous fixups and improvements.

Changelog:
----------
v2 -> v3
v2: https://lore.kernel.org/all/cover.1796973424.git.memxor@gmail.com/

 * Drop the patch that tried a hand-over for a frame that holds more than a pad
   can release: with the limit of 64 the reported program loads without it.
   (Alexei)
 * Add a patch that drops the aux data buffer of bpf_insert_sites(), which
   nothing reads. (Alexei)
 * In the patch that raises the limit, don't track the room in the array of
   releases, check the memory limit while slots are taken, charge the stack walk
   of ref_ent(), and add a resched point to collect_pads(). (Alexei)
 * Add a fix for a kCFI failure when the interpreter calls
   bpf_prog_report_cancelled(). (Alexei)
 * Drop the Fixes tag from the sub_no_slots() cleanup. (BPF CI)

v1 -> v2
v1: https://lore.kernel.org/all/cover.1796968068.git.memxor@gmail.com/

 * Drop the patch that changed what a program returns when its exception
   callback throws: a value thrown while the callback runs stays the return
   value of the program.
 * Mention a frame that holds more than a pad can release in the comment on
   ref_conflict. (BPF CI)
 * Return early from put_before() when the order is already recorded, and charge
   the loops of visit_refs() to the cost of the load. (Sashiko)
 * Reword the commit logs.

Kumar Kartikeya Dwivedi (12):
  bpf: Don't repeat a pass because the main program can be cancelled
  bpf: Mark R0 as a scalar after a void global subprog unwinds
  bpf: Don't mark R2 live at a bpf_throw() call that ends a subprog
  bpf: Don't log a limit that a failed pass did not hit
  bpf: Keep the cache of checked unwind labels across passes
  bpf: Fix the reason logged for a callback that cannot be cancelled
  bpf: Fix kCFI failure on bpf_prog_report_cancelled() in the
    interpreter
  bpf: Drop the unused state argument of sub_no_slots()
  HID: bpf: Fail the operation when the kernel cancels a program
  selftests/bpf: Fix stack_arg may_goto test for JITs without unwinding
  bpf: Drop the unused aux data buffer of bpf_insert_sites()
  bpf: Raise the limit of releases in a landing pad to 64

 Documentation/bpf/verifier.rst                |   2 +-
 drivers/hid/bpf/hid_bpf_struct_ops.c          |  18 +++
 include/linux/bpf_verifier.h                  |  23 ++--
 include/linux/filter.h                        |   2 +-
 kernel/bpf/core.c                             |   2 +-
 kernel/bpf/fixups.c                           |  19 ++-
 kernel/bpf/liveness.c                         |  18 ++-
 kernel/bpf/pads.c                             | 115 ++++++++++--------
 kernel/bpf/verifier.c                         |   7 +-
 .../selftests/bpf/progs/verifier_stack_arg.c  |   5 +-
 10 files changed, 128 insertions(+), 83 deletions(-)


base-commit: febf36481348604fc897fcefbb6499e3b41c42ad
-- 
2.53.1-Meta

