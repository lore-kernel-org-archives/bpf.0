Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227973;
	b=jCh7nxirqVxogQWhIBjaeg0yFdPGJPN0RyfeIHaiD1Y+Br3wAxq0gSgsDve+wXACZgK2
	 /u2GmSZDcxRqxV3BRheArOBnB1fT9GEzaCnMZqBx+z7skvfummFjrwjKzweBeZ2o8DjMs
	 iClNPGFHCAaBus3Sbg3YInr1kpxcWACRw3yL4CIyoTGxBsep004pNvh54OBNYCDbWZBoJ
	 WZpM34eRRgQpQoRNeKvYn3QhWd1Lywm0Kxj0n5qvOciOv18AzE+PrlgzZa6DftWWwLXc3
	 +pQ3gJOwxTAL265m5J9mwEh5TTIAjrWT8j9qKsXzRF0Sp2bqVZIM1ay4l1ioL8rgXag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=U6xj+rkmbt+6KJK0DYaqWrT3pjZMF9rFqoKIqEu4oR8=;
	b=v9QA1RRNET9QoXkJRjzaYoIVhWck8F8AlbOtpi2aFv2UQcn+M8IfCVKvIHWPWBwErfSE
	 jP+LWnWYmDqFZ5szM3JWBpXp6oDXJtheZNA+EyCAO4tct/QRzkxwjs8IcZozetpNMp4y0
	 VrdVm9klpp/+8LR6lyt3kLIwgPsd/cVZchOUgi5cMgDNxytWebQ8d10dZF9yIUUnQZLj5
	 RfUhFM4UtW7UJzQugG6PCDJ2PVI7DYIkj6kACyiepvHKFXJ/0Ie6ff0YGOiYM+phGezbi
	 qMusLVweqkzSf/fnxEC3FXFPARh+7AG3YAmWtoprB2hfus1Ih5sKGcNaS4HDepVUrzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jq9ewYeu;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00800606A31F
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 19:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00800606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jq9ewYeu
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so1643810a91.3
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 11:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227972; x=1798832772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U6xj+rkmbt+6KJK0DYaqWrT3pjZMF9rFqoKIqEu4oR8=;
        b=jq9ewYeuhXP+sadw1+aftFc4P1rVmK8Oqwni5//GsCuUV49Y1fAoHlX41vEegiydzN
         oC+PUqpjzlsrps3tYJPnjlGPjk7smJifpZqBOIHt1GoHtzq7RA29YsG51duoBKg+3Hjk
         lWWZO/Ukwol19EBR3M193HCpaoOilKK49f82Z/klyC6meJC273id8xysMmQclGvHqfSY
         N2r8I9kS+TSK0k9xuWwxt/xnAWtEM9wfHnuQ5Ev3yVGOoT5Dlbk++fTwGu8bBbuni+Hy
         /LuS5pVydEkAoDOC/5KSVf6E/jJUVIlcTOtFne+mAVygBJ7GwWjG+Td08D1PENm0IT04
         Clyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227972; x=1798832772;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U6xj+rkmbt+6KJK0DYaqWrT3pjZMF9rFqoKIqEu4oR8=;
        b=0TXnpAk+HCWskPf4j7iDAWAD5eekOrQVV/sxgOtLeenLGipVWvjm0vUkg4eOudgj5h
         ipYzR6AVOAJPADpan0e8bs4rGk+npGB2b+OHZ5hh3mArO1Qa3it/r1a1mt7OKfe62VHj
         mrx15C418j0chkKHpOdBxHpgDSAYneePPRk7qxZYf1zmJ36fMR2tXyj9uTqoYjpl7Fez
         VgvJW7N2vyuQ4mx9f2DVHP2ULrehjC8ZZEqdAaE6ZxkR/PD6qUd2of6yY/zFNwx+HvMs
         N9RPsJdqW9rw7rkQWJxYucfHOfL0soc9J2oI9i8KJr+EAaIGLBZ7hnBioUkLXLpZQD8E
         tPAQ==
X-Gm-Message-State: AB4q+uFhF/P9Qf9PKiYmrFxXoI2jkYK7A5ASI3hVw4fXLi08oVSvX6k/
	7OCVPS7IloUu5RfE6NN6jeg9rIQIK0N+rE0cVPLkW/mBv8kcwHxuL1hTwrg71z5V
X-Gm-Gg: AZFdTZdnmhkLAMVSX4DqE4ZyhzR8EFpZu9iy+cBk92wYAdaKsw68thQLyh586+bVFdL
	MfxevJFhS2YmkYY527z//6c5h3k7oEJ61EEc8TWiUkewVfy+wQnBufmamfb6OYZbkD1M3wPT2VN
	fwp9ezUnqpngiYZmvPD0IQwjkDhJUkM86rhJ1mP51U+J7iD32K7Au6SeyWc6PTYzvLATgUVI0q5
	nj+FLPCAKRr3crMs60JL01zHPQl3vxtKvYQOHy69PBSArTN1/D/FPc6mDwN1dqo9hIoswW7q5M8
	nfASbBKmo0/+v2kAnk/0hDNc3nSy/U5MVHFeE3Dj6UXUCQUbTJFPm39oWekhpn3BsECu6A9JjBT
	Gri3VCBLS4fLoU4cSpAbrnQzFgejSyjtatzZAFJCqoZcuq6Pf0AG0JUktX5DkGOUmACzuuFVHVV
	EZITE57XrPsedvglzp691+0qEXmQsqP3aQ66fjSmijrqiJCHSCaOKO+HTqHft0qLQASV1GvJfpS
	GBpgg3v+cQXHkikcuASAl9IZty0c1p9JAxCDg/ocS5+wSRhLFmCNN88hUGMgu4llAuIrnEQVNTP
	GDHlCajqhIsetl6Wwz0RrICJr8Dwq/7jS9poE7/xwDACpstF7hNQfUMU/qn7D8Xl48vscr6CN0x
	VQ7NAr5/1VX/A9fmlsm+L8gwO8XFe6uDwVdmq6oaQCnoODlRf0jsI4Rc5ww==
X-Received: by 2002:a17:90b:5866:b0:3bb:7551:85d7 with SMTP id 98e67ed59e1d1-3bbbaed2b80mr9283857a91.9.1798227972211;
        Fri, 25 Dec 2026 11:46:12 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm29101618a91.14.2026.12.25.11.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:46:11 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	martin.lau@linux.dev,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	ihor.solodrai@linux.dev,
	emil@etsalapatis.com,
	a.s.protopopov@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 0/2] libbpf: Adjust jump table entries when linking objects
Date: Fri, 25 Dec 2026 11:44:30 -0800
Message-ID: <20261225194432.406225-1-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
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

With clang 22 and later and -mcpu=v4, a large switch becomes a jump
table in .jumptables and an indirect jump. Each entry is the offset of a
target from the start of its code section, written without a
relocation. When bpftool gen object links several objects, the code of
every object after the first one moves, but its jump table entries do
not, and libbpf refuses to load the linked object:

  libbpf: map '.jumptables': invalid jump table value 0x48 at offset 128

A real program that hits this is the modern probe of falco-libs: 176
files linked into one object. Built with clang 23 and -mcpu=v4, none of
its 206 programs load; with this series all 206 load. Its default build
does not pass -mcpu, so only v4 builds are affected today.

Patch 1 adds the offset of the code section in the output to each entry
of its jump tables, once per table. Patch 2 adds a selftest that links
two files, each with a switch in a program and in a subprogram in .text,
and runs every case. It runs in test_progs-cpuv4 and is skipped when the
compiler cannot emit indirect jumps.

LLVM could instead emit relocations for these entries, but objects built
with clang 22 and 23 have none, so the linker needs this fix either way.

Testing, on x86_64, bpf-next 6eb627effe3d, selftests built with clang
23.1.6, with and without the series:
- test_progs, test_progs-cpuv4 and test_progs-no_alu32: no new failures.
  The only differences are stacktrace_build_id and tunnel/ip6tnl_tunnel,
  which are flaky: run alone with the series, the first failed 1 of 3
  times and the second passed 3 of 3 times. Tests that need bpf_testmod
  fail in both runs; it does not load on this machine.
- The new test fails without patch 1 with "invalid jump table value",
  and passes with it.
- The output of bpftool gen object is byte-identical with and without
  the series for every selftest object linked alone (3559) and for the
  multi-file skeletons, except the new test's.
- falco-libs (github.com/falcosecurity/libs at 0815626f9fe8 and 0.26.1),
  clang 23 -mcpu=v4: 0 of 206 programs load without the series, 206 of
  206 with it.
- The series applies unchanged to bpf-next 204d9a62039b.

Not run on big endian.

I directed this work and reviewed the result. Claude (Anthropic)
assisted with tracing the cause, writing the code and the test, and
running the tests.

Swarn Priya

Swarn Priya (2):
  libbpf: Adjust jump table entries when linking objects
  selftests/bpf: Test jump tables in linked objects

 tools/lib/bpf/linker.c                        | 131 ++++++++++++++-
 tools/testing/selftests/bpf/Makefile.skel     |   4 +-
 .../selftests/bpf/prog_tests/linked_gotox.c   |  64 ++++++++
 .../selftests/bpf/progs/linked_gotox1.c       | 153 ++++++++++++++++++
 .../selftests/bpf/progs/linked_gotox2.c       | 138 ++++++++++++++++
 5 files changed, 481 insertions(+), 9 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/linked_gotox.c
 create mode 100644 tools/testing/selftests/bpf/progs/linked_gotox1.c
 create mode 100644 tools/testing/selftests/bpf/progs/linked_gotox2.c


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
-- 
2.53.0

