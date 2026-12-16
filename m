Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418651;
	b=zfJ+Cu/WkoR/aYolpj8QPfj9bo3VTuKgFz3rcm5LUk3qUism9+wt17xTw5uyGUPBot2+
	 6WFehwd97bnGgO9+9MnxNxX5NOfKFMihtW5ocZQ4btDtP6sEXhtaPhGXO+vR8juJeGuv7
	 5mnopCYkIxVOecor/qek3qYEHJxWOPuqAxRzCQOw1Rivmpme3yeaqrhtll5GQ1CHnmt/2
	 17PWeeuLfgvKrBZO1A6VlMLaD8UrG9kxyr0zqNbaYWa4wABsqFvXRGNPJ8vnjXb/S/n1A
	 BCrtuBZTrjJEGx0Vht8gTiQt0W8kTxjnJ9490CW6wk5pbU4jePr4vv+baCDaDC+Iteg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418651;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=0P/w9lM+sYxeSuJEw9rm1hx6rtxD6dLM/dkttzwePnI=;
	b=1rTQsvvFRfxXy0l+WSKQu58IS+ZOwxt977upwTWKRgPmFDdGkYuctq+40uJ8EDBKPuhJ
	 EU83Iky+5ly6EoE8NYL85PXTgEBw5gUPcDTrWQqp8VGbLZIAQUyIoGYF2hBvrVFhNJf3y
	 Jr6r3spMtucjAsxNqBfT19VWu71Rs0uXVl1W014WOPa2gjOvEzqsJBOzKy755XJjKS06n
	 b2ZAgiB0iCZqKthu1alIlk611dQPxuxfXDGZXa5ulJPpB6QFmGyiVcynwHeVd6E+01php
	 XsJJ3FPVJGZqJcRtzNRhX+7o9gQr7AOd3OPL/MdL/QslZfUfVsQINkDWheStKmUHvXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lDBBOEPP;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B989606A31F;
	Wed, 16 Dec 2026 10:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B989606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lDBBOEPP
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B1251C0728E;
	Wed, 16 Dec 2026 10:57:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9B28760887;
	Wed, 16 Dec 2026 10:57:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 54B1F103C0FE9;
	Wed, 16 Dec 2026 11:57:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418646; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=0P/w9lM+sYxeSuJEw9rm1hx6rtxD6dLM/dkttzwePnI=;
	b=lDBBOEPPz+KIM8XdP8FAdcIvRoSgFcWIynvdVoTu8ocCp77YvGDoVR/LpLkP8ivUCt7vZY
	Hjy1vXFw+mZhuV7lPvPdqGmvyEQvEpCOCsJNLy9xLC4oUa54j3jU0z9ts04isrXOsYhKqY
	2ybxoyb89U9bpbmtp39LbRI/eR9Z5Yp2xiVnjW3rNwtAfhYqV3ARMcuTxE0bYQ85+DFn0+
	EUIyEhLW7jkmZHDqhH9u6FNTf2yqYBLhTRwOtHg3gP7ZlEtK79lYnOOJvrman7a/3Ur+GM
	U4SCL3XJ3Z9eG3DjmIJj58IffsqgAy5wRb/P7RomYY0SD1PFz6GkEZlRy/dcpg==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Subject: [PATCH bpf-next 0/3] selftests/bpf: a few small follow-up fixes
 for perf_event_helpers
Date: Wed, 16 Dec 2026 11:57:11 +0100
Message-Id: <20261216-perf_event_helpers_testing_improvements-v1-0-d2c45b088d44@bootlin.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNUQrCMBAFr1L224CJGNCriASbvLQrNg3ZWAqld
 zfq5zAws5GgMISu3UYFCwvPqYE+dOTHRxqgODQmczRWG21VRokOC1J1I16NxFVI5TQ4nnKZF0z
 NibrYCB3OwXh7olbLBZHX3+lGfY4qYa10/xt590/4+h3Rvn8AJ611RJUAAAA=
X-Change-ID: 20261216-perf_event_helpers_testing_improvements-96fe1d5d2c63
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hello,
this small series is a follow-up to the series sent (and merged)
yesterday for perf samples migration/removal:

https://lore.kernel.org/bpf/20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com/

The bots raised a few potential issues that look legitimate (some of
those were already diagnosed for some other perf tests, and fixed),
hence this small follow-up. This series ignores a few points raised by
the bots:
- risk of 32-bit overflow when passing the counter value in the bpf prog
  return value: the test duration is assumed to be short enough so that
  it does not end up being an issue
- risk of skeleton breakage on 32-bit userspace: up to my knowledge, the
  selftests CI only run on 64-bit userspace.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
Alexis Lothoré (eBPF Foundation) (3):
      selftests/bpf: use proper assert on returned fd
      selftests/bpf: make sure that the tested perf program had the opportunity to run once
      selftests/bpf: drop duplicate close in perf_event_helpers test

 .../selftests/bpf/prog_tests/perf_event_helpers.c     | 19 ++++++++-----------
 .../selftests/bpf/progs/test_perf_event_helpers.c     |  4 +++-
 2 files changed, 11 insertions(+), 12 deletions(-)
---
base-commit: 617f6be55d5f83894951ac07db56d576d8c7781d
change-id: 20261216-perf_event_helpers_testing_improvements-96fe1d5d2c63

Best regards,
--  
Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>

