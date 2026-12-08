Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.152.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765199;
	b=tLWaxcLB3Hao+QBW4oZ8mVyobyDN0SBURLSw0a4Kag19O4jOgCLtan9gx8mBgKxTcu2s
	 qa7PB1Zvabqux0V9q68Fd2T3WSGl6YDGsgrwKYwhTXyEfRnqvWOCiIWUxNI6KnqcTRXEd
	 GOG8wHzL1CXU/vIgMyx+ZbuCVNy0ecW25ElDWBgbH4tJ/rA30CAb11fD1Mqz17V5APJ3b
	 rfFN397mHemCiSnMvDKGaAbK2h+XpdE+N2KksHKeXyhuXglzYQBoxHpovpJM3s9ieYA8s
	 Xq5SjPhvt9H5tNQoNV0PZ5E8liupNX4coVgaXocm11PEKMPLctFljWZXJJLPF0KmJMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jbwd/dAIqVJsS+DCJpJuFsd0UXuvExXJijAdc7f/WIk=;
	b=debXTByxeuOWb+t+XgLJMcs8BDx+eR7k52tAipYjZSPXOMJIj0hy5loaE+W9hS7K/NDc
	 fF787v1hZ6qMGoK+XXc+3vmgB3IEA0KbBGPwvpDq1CN6QEFX4riPX0l5HGI5PLXgTecP3
	 ykZBnAmbU9QjYiWl0v5cLTXJCK2cw6eJQ5Oo3Zpe0aiH9kJsenXlv+yoG+zU9m+I9okxw
	 +9qPTAXdTot3lo99g+z/ZTPiwc0UNk0CbEXU54/OxzvaOQbfXAr/S9Jy6omL6oQd9Bt/m
	 QbtnlebbVt+W7Bl0D5yyykaDooBztIbQkJTzY77Cuj5kDiA3eY4b9XkIw+0KRSW7jFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crowdstrike.com;
	spf=pass smtp.mailfrom=crowdstrike.com;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=FH3c70wL;
	arc=none smtp.remote-ip=148.163.152.16
Received: from mx0b-00206402.pphosted.com (mx0b-00206402.pphosted.com [148.163.152.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D462C606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D462C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=FH3c70wL
Received: from pps.filterd (m0354655.ppops.net [127.0.0.1])
	by mx0b-00206402.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8I05j71463868;
	Tue, 8 Dec 2026 21:26:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=crowdstrike.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=default; bh=jbwd/dAIqVJsS
	+DCJpJuFsd0UXuvExXJijAdc7f/WIk=; b=FH3c70wLCnx5NMwH4oyIOKBkT6Xv4
	MX7ntezJp4YKisFNWTfe8oflDzZ6/4DNKlsswl9Lc0LATywGBUM8hIo11qSFJebU
	28g4NfAgUoo+HGYDYdNwgcbr3uSDLbxfCCyp0DA6Mqih2RO5GWN8CJBX87sMNKzy
	j7k2u7+NmeM0d5PS329lqVLp0Zt9mTAUse1b/uxJ2XwxCv8MAOsR7GvuanK3owTm
	lxP5c4aM719dMGqhrRtoY/0beFMHGgwJhWaUzAPepNkXBaDEcjEv47BPBmnrEUHy
	0FkvkKaVKVHTRyzRT/XLA23lA4wPjuHrVETnkYPgfIpXtCKDAil7f9dOw==
Received: from mail.crowdstrike.com (dragosx.crowdstrike.com [208.42.231.60] (may be forged))
	by mx0b-00206402.pphosted.com (PPS) with ESMTPS id 4jeba8c8b9-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 21:26:23 +0000 (GMT)
Received: from LL-DJCZ134.crowdstrike.sys (10.100.11.122) by
 04WPEXCH007.crowdstrike.sys (10.100.11.74) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.53; Tue, 8 Dec 2026 21:26:22 +0000
From: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
To: <bpf@vger.kernel.org>
CC: <andrii@kernel.org>, <ast@kernel.org>, <slava.imameev@crowdstrike.com>,
        <martin.kelly@crowdstrike.com>, <linux-open-source@crowdstrike.com>,
        <jp.kobryn@crowdstrike.com>
Subject: [PATCH bpf-next 0/5] libbpf: BPF maps manual creation
Date: Tue, 8 Dec 2026 16:26:16 -0500
Message-ID: <20261208212621.1900721-1-andrey.grodzovsky@crowdstrike.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: 04WPEXCH016.crowdstrike.sys (10.100.11.68) To
 04WPEXCH007.crowdstrike.sys (10.100.11.74)
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3OCBTYWx0ZWRfX71VWig2UUooW
 tKoBrkrinE4tczmZq7UKJtCoSqwY1zUoJPQRf+Mc61xIb5fWRPoeYvrGKFc7nhGSbngrJPPYKW2
 c+SmL6rbKfdTvScM1TUU0nBJZ0I36qB9sPuRYWGTHd8D8Wrlffr9
X-Proofpoint-ORIG-GUID: SSPxs6Yf3O-EmMl9yXA8g7J1fU3GtU6j
X-Proofpoint-GUID: SSPxs6Yf3O-EmMl9yXA8g7J1fU3GtU6j
X-Authority-Analysis: v=2.4 cv=dIwzC+Zb c=1 sm=1 tr=0 ts=6b187600 cx=c_pps
 a=1d8vc5iZWYKGYgMGCdbIRA==:117 a=1d8vc5iZWYKGYgMGCdbIRA==:17
 a=EjBHVkixTFsA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=T2KQ53IYiC3MXPrxx8bB:22 a=vDKVRhTs-M86Ea50iKLw:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=pl6vuDidAAAA:8 a=9bT0vsizum8ZGAyvLLsA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3OCBTYWx0ZWRfXx7SY9uT4EPfK
 JcWrFhrxxZ8FOsZu86P9x9QHH1NINF3peVVo8ybWx8mI+3oomkiP4FHHLG8DXVoWbB20f/LqZlP
 /0i6v7gNWLRhd1gfg6Bh2xzZ86HihLg6SdJg/bILbxsJ7lesdks1QBDxa1B4D7mE3A3Q5CtepiY
 CRm8K+mTBC2XBTQtHCkpqiquuUfY7Mr4pNbs0wipfDi1mYntGv2FLSTvJGOODPC0FuTAX+7fT3F
 zrpDTaGYNZ6ST74LG98Q0ophN/8YybB6V24QErKTZJI+jVJM9lzVWD76fzYYN5c1TEr4rCIkJjq
 HQL4+UNghdFRGIt6nFo7P5VwuGm0hVKTqp7LYa9bFFGaJjn2/k1SNuKevxKfUVp/tMsoSAvDCW/
 BbIKF/LS3QYXL7JY8X3DJseSrfCRJgzzIskptlCgWwvDjhxBvML5ZZdr2pSwpHPy7IYrGHoZgNN
 +LkB4w6vHQjyw/h6Ddg==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11990
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080078

This series follows the discussion in [1] about extending manual
loading of BPF programs [2] to BPF maps.

Motivation:

bpf_object__prepare() creates every map of the object, including the
maps of MANUAL and DISABLED programs that are loaded later, or never.
A large modular BPF object, whose set of programs is decided at run
time, therefore spends kernel memory on maps it never uses. In a
memory-constrained environment, such as a container with a tight
memory limit or an embedded system with naturally limited memory
resources, that can prevent the object from loading at all.

Design:

A map gets a create strategy, DISABLED, AUTO or MANUAL, mirroring the
program load strategy. The default stays AUTO. A MANUAL map is not
created by bpf_object__load(). It is created when a program that
references it is loaded with bpf_program__load() or
bpf_program__clone(), or explicitly with bpf_map__create().

We tried to address the comments raised during the original discussion
in [3]:

  1. Keeping an array of the maps of each program is not needed. The
     maps of a program are found from its relocation records, which
     libbpf already keeps for MANUAL programs and which include those
     of the subprograms it calls, so there is no per-program map array.

  2. Maps should not be unloaded and re-created once they are created.
     libbpf never unloads or re-creates a map. A created map lives until
     bpf_object__close(), even if the program that created it fails to
     load.

Which maps can be MANUAL:

Any map declared in .maps, except the ones libbpf must create when the
object is prepared:

  - internal (.data, .bss, .rodata, .kconfig) and arena maps, whose
    memory the skeleton points to only after they are created;
  - struct_ops maps, which no program references and which libbpf
    fills with their programs during the object load;
  - maps with static slots (.values), which libbpf fills only once,
    during the object load.

Memory saving without manual program loading:

The memory saving does not require manual program loading. An
application with disabled programs can set the create strategy of all
the user maps that can be MANUAL (see above) to MANUAL before preparing
the object. The maps used by loaded programs are still created by
bpf_object__prepare() as usual, while the maps used only by disabled
programs are never created, saving their memory.

Patches:

  1. Fix for an existing bug: bpf_map__set_type() could change the type
     of a map with static slots, making libbpf read a struct bpf_map as
     a struct bpf_program, or the other way round.
  2. Replace autocreate with the create strategy enum (DISABLED, AUTO),
     and add the created flag and bpf_map__created().
  3. Fix for an existing bug: map-in-map slots were populated right
     after the map-in-map was created, so a slot map that comes later in
     .maps had not been created yet and the load failed with -EINVAL.
     GCC BPF emits maps in that order, which caused a test failure.
  4. Add MANUAL creation.
  5. Add the map_create_strategy selftests.

Development was assisted by an LLM.

[1] https://lore.kernel.org/bpf/CAOu3gNgXcryEHSjSxW7u5Nx-RBj9Bfn+h_YZv5fGvD+0arGvBQ@mail.gmail.com/
[2] https://lore.kernel.org/bpf/20261029223348.3730738-1-andrey.grodzovsky@crowdstrike.com/
[3] https://lore.kernel.org/bpf/20250122215206.59859-1-slava.imameev@crowdstrike.com/

Andrey Grodzovsky (4):
  libbpf: Reject bpf_map__set_type() on maps with static slots
  libbpf: BPF map create strategy enum
  libbpf: Populate map-in-map slots after all maps are created
  selftests/bpf: Cover BPF map create strategies and manual creation

Slava Imameev (1):
  libbpf: BPF maps manual creation

Andrey Grodzovsky (4):
  libbpf: Reject bpf_map__set_type() on maps with static slots
  libbpf: BPF map create strategy enum
  libbpf: Populate map-in-map slots after all maps are created
  selftests/bpf: Cover BPF map create strategies and manual creation

Slava Imameev (1):
  libbpf: BPF maps manual creation

 tools/lib/bpf/libbpf.c                        | 545 ++++++++++----
 tools/lib/bpf/libbpf.h                        |  82 ++-
 tools/lib/bpf/libbpf.map                      |   4 +
 tools/testing/selftests/bpf/Makefile.skel     |   2 +
 .../selftests/bpf/prog_tests/btf_map_in_map.c |  60 ++
 .../bpf/prog_tests/map_create_strategy.c      | 681 ++++++++++++++++++
 .../selftests/bpf/progs/linked_map_in_map1.c  |  28 +
 .../selftests/bpf/progs/linked_map_in_map2.c  |  15 +
 .../bpf/progs/test_map_create_strategy.c      | 141 ++++
 .../progs/test_map_create_strategy_progs.c    |  39 +
 10 files changed, 1459 insertions(+), 138 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/map_create_strategy.c
 create mode 100644 tools/testing/selftests/bpf/progs/linked_map_in_map1.c
 create mode 100644 tools/testing/selftests/bpf/progs/linked_map_in_map2.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_map_create_strategy.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_map_create_strategy_progs.c

base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
-- 
2.34.1

