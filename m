Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472573;
	b=kv+rVqZWr54dSerHMrKioWsqJdIWuAIhCK8zXcuvvobx1ndpq/2pvTkGmxfX6m9i3nuP
	 1KrKW8zvvaNveK6lodYUIqrrSk0qbOKmYcdw4U347pygj88bpLx06RreqLZHi4a4JQ7K9
	 DeMMPKgIlz6eOk1z09InJ2VIrclbhUL8hoFGOEE/vcLF9r3mX0T0ZXXOCNY8s4XQDRoNj
	 i3/NJO2UF8YVLFcpi0Gvz4lwI7NhvZEye+K24RI60BGDpyAhunMucpXp+LSANfuWGdZ6X
	 txo/blNJc27EH41V16/+cJHR19IIUBxxqL+JtNV7iPSrnq+DkjFGgAh+bweykfG2CcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ak5A85J8mmqjvXHChlVpIqSx8vwd/MASL8OFEcewiJQ=;
	b=Iy2o3GZIPZZ6nYhUd/ULPkLSKo+E9ehNuLxVF7EJg68j/CU3TbqbjYyYDvA0GDQgk5jK
	 TTo3mMKeQixojqJHGlsNqu0Uy2w2ohSKOnfhjPp4oKT4nXoBrNxu/ZM6bzxyuJKlhnCCU
	 CvvLXiL5OTaAYp0Ph1Tku1AwSl2fg+VyGxwNG8s3QwaQH3VucLIdFuKYUhRqENk/U67DE
	 4/OPi7oP8/MQkcbrKq8e32WL5pB0FYKBsZSE5Lq26iPadjAgkc2n91BCN8sDY85Fobs4I
	 ozhxxtAFWHjNBtVP7Z3uVeh5qI7ZODpRBxVb+BuuC/kOY0SGAxRlCvuZfgtL4zxf5wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AXVG/6YA";
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CCC606A322
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 01:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CCC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AXVG/6YA
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso2543341fa.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 17:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472571; x=1798077371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ak5A85J8mmqjvXHChlVpIqSx8vwd/MASL8OFEcewiJQ=;
        b=AXVG/6YAYr/lsE4+4yVuBNiT3iJtcvDWaN/fJhO822rrCmKSbnyfSzeUOW+eOiF2k4
         /Uc//3Uey4wL+tf0nZSyMaL4QEDuHBBINuniGJEzWysVrDZu4UQIhw7eZgtai7O6YkX9
         Lk3NpXrLzf60PSpjyZhETwYbGVWJayrq2Y1UCYEA4IOnpJmhVVCP6007aJNhMgv2BdjE
         ysO0ED1wF/nuxKFTTR2JNBJwlblLMJMg0PSzAeI3Z+3lvM3TNd7snYMiolb9Jy3bDbZ1
         NDIB5/jyFuxNJ07aCwjvxxkDoywZnhoXcJ48CHN+CYmO0yeI+b8B5YkwXf+sHQ7gYHlU
         dA0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472571; x=1798077371;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ak5A85J8mmqjvXHChlVpIqSx8vwd/MASL8OFEcewiJQ=;
        b=t/g7RlGxVFoXkYcHPIE6VZTyz+t585kcE1yCOCAqIlA/4Nm+AYamapPCrHCnVj4zKz
         wQBDwwX4vCHTT/Ken240Y+GYTd+5PfcTUeWicSQR2OcPYs6svaDbmSLx+MYEVVBY9QzT
         sjvKfM27r69P4nhCY0v3bseObbLOZZhhdUArZ+Hwtu7uNnZbmzRQ2N5aBW6wPYX4ysRA
         SLtEkgFjhLpNMhITdEtqXGPT0PQf59pZC+i6WdO3Gg8tc7CnFmriS+BE/p7B0go+GkZH
         hr0YWZ0CCfwfrPt7EoyjIhBxi9zvf9HqtjHVw/hp99+OTJuCtEv+3hsj6OVI5sU5Be/G
         svfg==
X-Forwarded-Encrypted: i=1; AL+hErFRp5/OLCoPKlyuE35YSILigwrHLtxEMOM/OyqTUoP7eBq79JfenL/QunGNKNnbT9tpEOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe4omPM9AblAv11SyZPn0MPMxFOzXC9rPaPGR375tO8crEmx+f
	Q6fCtp5TL8ORHON0/nhNcvQE19LFp/MTk1vd1v40AWUXjKlFcHBa1e7v
X-Gm-Gg: AZFdTZdx59TnEEZ+d0dhQvQ3fkmrf817RxxwwoumXIwGr3sEYiujBerBKqxzOIq/C0u
	yw+nikW3Di+WEgOXnIRPBuRTIdJp5kDzLv0XndYZqKJMl+jclIC5AF9MZWfXj+2tpockZUy2TgN
	DtOkwdfdkXxGIm/My9VO1W51pihs1SbWuHl2JOr/s0sAIRIkUDWBOlek8nJFGHBPmKWRGe5oxBq
	DIXjtYRNciPUHSL5r/dZw+tfvR4gaDJdaQAW/a7hK39KpwfGMiyjPL6W4F2nu4oVJg26yZeRK07
	H2hwV78TVSIDKH4HPd2CY4/m/k98sVWkQ6LNtET942+ZTpTCoPXxc1IIyHYnowJWTnF7qOCEME/
	bi10ZZfiHcUiInFjuRNolvugPPX33c50CQgSlhJCRdce1N6ExaAbEyRU+dUU2YjXK25Le3rLdb1
	miZXOOl6+6LKh0eysk7Um7nQyvISyQMaDJoT7CIa0c6q/6NKExbeCtcEhxJKoHvbAYo+dCbqG3m
	la2sKTDB7GGFFlsUKUwhw0ziN/sBxY8Ot+LkUuIfQ9z6iJa8mpzrpGHSxHeM2jji/DTjeUZS4pE
	ufVGzM37IVNB+bQHmbTFzWZpQoSgrRWzS9KmrNsluEiQFj4ijggmBaDvzIqHA5cP46ip/YcIf4j
	OwLW6m5LRjZ/fgO7nfd28gQ==
X-Received: by 2002:ac2:5695:0:b0:5c3:96ed:8117 with SMTP id 2adb3069b0e04-5c55ac7bb55mr117515e87.15.1797472570797;
        Wed, 16 Dec 2026 17:56:10 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d1f4sm1468166e87.55.2026.12.16.17.56.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:56:09 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	KaFai Wan <kafai.wan@linux.dev>
Subject: [PATCH bpf-next v2 0/4] bpf: Remove uprobe_multi breakpoints from forked children
Date: Thu, 17 Dec 2026 02:55:40 +0100
Message-ID: <20261217015555.30191-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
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

A uprobe_multi link with a pid installs its breakpoints in the target
only, but children forked from the target inherit them. The program
never runs in those children, yet each hit still traps. Lazy removal is a
good fit, and the cost to the common case is negligible.

Patch 1 fixes the pid filter, which rejects the target once its thread
group leader has exited. Oleg suggested the fix in [1]. Patch 2 tests
it. Neither depends on patches 3-4.

Patch 3 has the child remove the breakpoint at its first hit, as Jiri
suggested in [2]. It needs patch 1: a vfork() child shares the target's
mm, and would otherwise remove the target's breakpoint once the leader
has exited. Patch 4 tests patch 3, including a vfork() child.

A forked child calling the probed function 100000 times, on an arm64
VM:

  bpf-next      53142 us
  this series     138 us

The target's own calls take as long as before. Each removal walks the
child's vmas: about 2 us per probe with a few vmas, and 100 us with
20000, where a trap costs about 0.5 us.

[1] https://lore.kernel.org/all/20240827104052.GD30765@redhat.com/
[2] https://lore.kernel.org/all/ahNzlAfUnymDDGOR@krava/

v1: https://lore.kernel.org/bpf/20261215215837.43356-1-od.bjerke@gmail.com/

Changes in v2:
- Split the tests into patches 2 and 4.
- Patch 1: correct the Fixes tag.
- Patch 3 (was 2): check same_thread_group() first, so that hits in the
  target don't reach the filter (Sashiko).
- Patch 4: also test a vfork() child.
- Tests: probe a function of their own, as other tests attach
  uprobe_multi_func_1() without a pid (Sashiko).

Odin Bjerke (4):
  bpf: Fix uprobe_multi pid filter once the thread group leader exits
  selftests/bpf: Add uprobe_multi leader exit test
  bpf: Remove inherited uprobe_multi breakpoints outside the target
  selftests/bpf: Add uprobe_multi fork removal test

 kernel/trace/bpf_trace.c                      |  32 +-
 .../bpf/prog_tests/uprobe_multi_test.c        | 293 ++++++++++++++++++
 2 files changed, 324 insertions(+), 1 deletion(-)


base-commit: c37bbddc046e38709f759f9f2fab4bf7c5c99be2
-- 
2.50.1 (Apple Git-155)

