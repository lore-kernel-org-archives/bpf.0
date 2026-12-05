Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505590;
	b=373yIELAD3c1w5xcctfbOQEx2OguAnGUddZCA8+A5yYvVDJG2rJeKoaTanCVAsi0u2kX
	 AdzG+unN5uMr1MIKYzzcX1XCRoD9jgZU8XyE/sXXA6X9mK7t+Yw8b/EAFrMhtIcrmsv9P
	 R+ykNskm8uIKXZBZpH7pDKsQ0wbcQG54/myirF9ySD4kp/mToZAMKQqKnWaO1iYubEkqt
	 FPNEsQZsI8TjctJUG+sWFePtwL2gxBT2IZ6B7jdpxB+f5drFnEsHJQ1kA+8xr4N/bm5V0
	 h3iQ22KToibbeKlF29F3cX1/IErD7HpoydHk+oU9P8S6eGzNsKzeOVPdreeaFGRgkGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Jv3pDkE8BAalfI5c4I6CZenaUp+IX5u1MhF5ZzMKNGg=;
	b=wwGMPSqq0RyPaaMQY66AMBSJMDLluvwxitz9xSFEVO3dr5NqGZQlf7Pu1t0oPPZ1b9re
	 gZrQlkKjn+6uEbKZVcVPyYfAXapANk/YxJoX85l/SQsgpBR+DmJbUiCSHmAxZgeOMZue6
	 fmpFfvXZMf/p/tV7d4qxOBnFyHj3+W1m8mBEiyc3Xry8bdHMHcwxn1ktoSeDAD0ohjT8s
	 a/I6Y92Ivex2vnGn0hEQjS1XNYNAlEtk5jUR2ZPwQWdtYtwFcvXCCCmelsm6Tjug9JShu
	 hL/UJqPA6Fd6qyRMkTvjGh6Mtd5FtEDa+/JcXUt/fRUyYpmWuygRMKorKYzt5AbPpbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mcblQSG/";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B22606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 21:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B22606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcblQSG/
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so21148085e9.1
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 13:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505588; x=1797110388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jv3pDkE8BAalfI5c4I6CZenaUp+IX5u1MhF5ZzMKNGg=;
        b=mcblQSG/9mzp2W3zcYbxKzRwl3P7jNtrUOPSmZ92IqKPZ00WBAwjxGT2apX2OF3eU1
         fKVnjzrAyvRRwym6RLhBCGIWfLCH2ZoW5lf5CfiaqhsGIUVt+x0UpNrEM+AsG/9jciEd
         ylvE0oX+txRwIgHYi4L76GvxOWPlJjCQrRrYDIFgcv6NySCpQkYuekmADfmdwNUYPopz
         uxXva1kjAeu/+77I2ePJGbnvPOpAloi0tVHSC6QfHHJhN6I5+QYycwGD1jG91/EoKNgY
         ynjeVQh/GhWTixaCMBAuw9Xi2JTzj/clMi4Of8le2T8So+xkqdufn8dTk4EDmz31tfaO
         p1xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505588; x=1797110388;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jv3pDkE8BAalfI5c4I6CZenaUp+IX5u1MhF5ZzMKNGg=;
        b=FVgxhy/gW/UQm+VD+zHwWkkJODiGr/TIGfk6oi6EizpMrtQ4W0LIsd33QfDOQuBzFB
         Agn61rmdl+3XYQj7WpUAXGbGolweTVVyTEBfoSiNIoD/6EuWZ/3nZCV91g1QzRhiIACN
         Xok4DmCld4PRHybIOI0DzqquybUb4D77YrA8IO488oCKDHXQYE14HLg8WKJTg5Bgy4T0
         1Xyby2gIxHwxIkDONpVWCTtO/v7ntEU6uhhVlBFZR+dnJvscUcS+HNChQNRoF+nEnNRA
         IlhrfyxPGLp6QU0s2Jau+58qerjN0hcbKcHD9LgkBlMCIPH2GSxm/RINOOyMAU/Fh6y7
         muzw==
X-Gm-Message-State: APuU4Z8aRfeIsdBTjO6RqLd+gl8Tw++ubt1XGHhv/Yps33gQtbQX+/H7
	w3EExlKITO/mNL98KtYDxlemSAcrSFeMUTXZ92qSWhRQetXnPvxseszr2F4kZydlslCaadQk
X-Gm-Gg: AZFdTZfwp2KJT1XLiJ1mourpCjBN/L+Kpvkfc1VNIN4jtJ2kP4FD2smtpUJqkiLUQK8
	rHADc9zkO5brqnWOs37HLUBX+OyxjYA6439i4dB8gxIbhBC71onTMH7udUt9OXsOo9/MG6YJ2Qs
	SMQ6HlwcWoeCpirhEYfP39eRZqMfoYwG44OmooyUCZXcNejPuzds/LKGvwXdRq5H6oUxZN90Tu+
	ImEKja/FMh7xgMr9z/m01Eot9rIbm6qdun7D/7WhnRSABZzm4PQb/rEM17yW2EwseM01iQxyYo8
	iI+1cRZS7FSgPVjBHLqcCcoeiBq04S3dKNqlU5pe7LgshMsfKXvssa/apTuHZKhwiF0qzcK6pC3
	o8EDQeGkf+mrwaRK0fzc98rIoC0XCh2XszhOJk0KF0Sgn33K0ifEe1xu4V7PjLLtxtP2DAIlFDB
	gTGHzYj/451rLf4IjnBun1VaeJPGxoA5S4xo8byie6mnSm2qbF0XN/jCYDCc+b1S+TDJ7abDRJQ
	e232ZQ7Qt4BbyziRvkGnvOuI88FOmzMdXLLlbVDLn3mkfK3nwgVTQkPPjDfv65+2le/RaAbLPwk
	KlDQIzVxmQZe9Cbvy2oxXzFFLxPBTSLcQq590uOke7Don2/6NtMUyhWxURJ2xQ5yAdtH
X-Received: by 2002:a05:600c:3547:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bbeb8bbfd7mr109832635e9.20.1796505588242;
        Sat, 05 Dec 2026 13:19:48 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm13423061f8f.3.2026.12.05.13.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:19:47 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf 0/2] libbpf: Fix elf_resolve_syms_offsets() for binaries without .symtab
Date: Sun,  6 Dec 2026 00:19:37 +0300
Message-ID: <20261205211943.859833-1-mehmetozkal12@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bpf_program__attach_uprobe_multi() with a list of symbols fails with
-ENOENT on binaries that have no .symtab, even when every symbol is in
.dynsym: elf_resolve_syms_offsets() keeps the -ENOENT it got for the
missing .symtab. Stripped binaries and most distribution shared
libraries look like this, for example libc.so.6 on Ubuntu 24.04.

Patch 1 fixes it, patch 2 adds a uprobe_multi_test subtest that uses a
stripped copy of liburandom_read.so.

Tested on the bpf tree (base below) in a VM with test_progs -t
uprobe_multi_test: all 20 subtests pass with the series; with patch 1
reverted, the new subtest fails with -ENOENT.

The series was written with the help of Claude Code, an AI coding
assistant. I reviewed the code; the tests above ran in a GitHub Actions
job of mine that builds the bpf tree and boots it with vmtest.

Mehmet Rıfat Özkal (2):
  libbpf: Fix elf_resolve_syms_offsets() for binaries without .symtab
  selftests/bpf: Test elf_resolve_syms_offsets() without .symtab

 tools/lib/bpf/elf.c                           |  5 +++-
 tools/testing/selftests/bpf/Makefile          | 12 +++++++--
 .../bpf/prog_tests/uprobe_multi_test.c        | 25 +++++++++++++++++++
 3 files changed, 39 insertions(+), 3 deletions(-)


base-commit: 12e84ae1e0bd1f221eb804ecfa2a1e2105270015
-- 
2.43.0

