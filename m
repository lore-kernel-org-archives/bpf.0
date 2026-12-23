Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026147;
	b=CRMzJOLodU+5GPUSeFD6QAyyIjb3EjJXKacJA318Otn+wxTtffRv062i7mSBSvTEjeNy
	 ofITy2kpuuGRs86G+KymZ53cC2ZkqG7UPaRC6rFAjzwRsNUciPHjdLL+9TFToZxuwZvCy
	 6wi7XgD09PyVpiMvKNgzAzFLNzCxfl1ZC01uGpFGcYE9MOddw6Xw4b5k8ZjfmSfpLw/Nj
	 XygtbA5QFSQkBp8Dzq3xYDAjpipCDgBVaU3vt+pM3FvvwBTNK1jT5zUWYBuE+1zoci/8j
	 GbY2xkwBLp0Q7O5r/aM60GBkh3pQG+In9hkV4XGs22rG0xwaOm5j1VF0LgIZmuom2Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BH/s9kZuzLNSBGOLT8cY/qPupLn5STrTUKsbPAiFmCA=;
	b=hEczFbbtU/4FshWEocMCnmeTcnTlJiyNtPZU5mhU7JqUVkFjJQh9T9rAKNjahUGBzS8/
	 jOvTTbFQLf2e7IXt2xssEPYULFpFszpJdHcqMAVBsTvjBC40GEuYQNIESPExiGZJNxIuA
	 5tZ+2NUTuZmYl0gpbOMJKuCMLUBE/xozBddcG4yPrQd+a8nMEv/SSoGsyBkw0IFyqCvnO
	 7Dec7SQ7a72x5kGnPnLFc7zzZONKTgaDQc41IEomFR/hBS8AHejW25adxZJzAiXwJt5vI
	 u2jvYkYYrgcbUXm3FlLb6GaDwn1D7SBbiYn79c8w+j8x/wFInVeXMx37YT/YU2r136g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlZswdCJ;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4436606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 11:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4436606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlZswdCJ
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f156ce1844so988332b3a.1
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 03:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026146; x=1798630946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BH/s9kZuzLNSBGOLT8cY/qPupLn5STrTUKsbPAiFmCA=;
        b=qlZswdCJEkQAPYnelqAMVAitahm99aN4EkBmTLWv1e+uPbGLygYdTMe8WCnC2u0mDI
         J2046VrMaxRW4r2MvFcycJpiUtqo5USFXg14UiqUpdO8HuKoUUT8PifpAAbPFw8YxHlr
         JnxW3yj7Li1JsIHcFlcucCLWluvDuPdHqJKO8OTPj3co5ooLAsnwBnrRYNVo4wRVWlNA
         TkcJiIeqc9/oYGVZrVMJwx5fVrFVRyaOwjsi51xf71XZm05wWuvfuXyuyZ808P/QaFcM
         GkoFzk4eRewKAA/3S+xT+noIIA5tIXkL4qDIzTE07mc+aWbQcZV2owyx8bsqxSqJc6WT
         oBGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026146; x=1798630946;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BH/s9kZuzLNSBGOLT8cY/qPupLn5STrTUKsbPAiFmCA=;
        b=MfdBbf4ujM134fkfJVlCXq510bTa2s0NSPVMrz6BAl992/onM4whnsVsDUAtYOa3CS
         pHEZFGmiwSvCczVcLq9Fq9bzFMLTe1GKNOSlqYj7PVgkHRhwghSEZsLWlbZ9GmIE3Az7
         j5UK87WQeN8vbWhCL/ziXI+9U2+wIcNbc1kSpQBkEkFZJhKOVGJNhtsFHCvLnTR6rdJt
         J7K4Es5YfEI6OqUxG4//KeBYxNhXjW2J2gS4+HwCrcqTwq7NLYUJhbKkBjgvi90q9nPS
         EI8aslq0+Nvk2iEaTtz2eV/cfSnPUhALv+Ktuz835lzue/8Vkn4aGkOKgctFOyTGctGF
         uF6g==
X-Gm-Message-State: AB4q+uE3oORYNwebNHKJUzsjF+1RhXrRqWmU0GCUdjz95WjFOFAA8otR
	xIC9GKtB8hK7MeuFZ6gxlZDk1Nt0NSB4bas5uISVrmVpSNl0yZZw6G/EWQhQ0hcv
X-Gm-Gg: AZFdTZfbir+5jq+0RWV7siw69nLX5DuwLJi4WiBRl7/DJ5EwFg2C++Y7uC9vDKDArKi
	ed7+6mt07pO3Dh1TQeX80eWXwcMNIZPFmT6XYQLCPSbeiWzrprEVTXbG/DLF0ZuUtVY1o4IXxBB
	fLydKSMS3YX1GQ9GAGxnUTn568QWHe/OSsjmPkFAFdGSOhumy38qWP4j0tJyzvfUsdhQ4kpUt72
	V3+qzZN6wDE0LE7ylWXUh2lpPx+RPlU6Hu+bmC9LZ0Y1IIXQxeIUV+m7SGfzsBFJqFVjvAeSVYw
	9LQ0gKQRDiBJJZom0IzFNjdjfSnaEApFhvnxuj5ZaGyN6tJtKxpK2PStBjDnRx0ZaWzN9Ue5UzK
	uzglGOFJRvZJ4CnXRQ6igvS0xuraImydVWjpSe0r5yVxz057lb1ifetTUpZedpQcRFP9HTGV2j6
	xOODg6nrlJd/mp/4SavxtOEIDscdda60xwcbjip9idT1Y3xj5JWpiWNwOoFYD+D6wS3ZlRa5gtS
	XGaxlM+d6OfvkAP1GvBaX6LGUNa+Q/yNffr6eorxUA48kirVI3+Vls6il04KNv211ckV6PcsLyW
	OIwDU25emt2DmTIvKFu3H4aGQ3pWt0eqotEzy/g2TUSX9+uvw1b6lTE=
X-Received: by 2002:a17:90b:48c1:b0:3b9:60b7:c27d with SMTP id 98e67ed59e1d1-3bbbb46ef5cmr3783862a91.31.1798026146012;
        Wed, 23 Dec 2026 03:42:26 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm20172254a91.10.2026.12.23.03.42.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:42:25 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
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
Subject: [PATCH bpf-next 0/2] libbpf: Allow clearing program log buffers after object load
Date: Wed, 23 Dec 2026 19:42:08 +0800
Message-ID: <20261223114210.675-1-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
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

Applications can free a per-program verifier log buffer after loading
the object, but bpf_program__log_buf() still reports the original
pointer and size. Allow callers to clear that reference with
bpf_program__set_log_buf(prog, NULL, 0) before freeing the buffer.

The first patch updates libbpf and its API documentation. The second
checks that clearing the buffer resets both the pointer and the size
and that setting a new buffer still fails for an automatically loaded
program.

Tested in an x86-64 QEMU guest with Clang/LLVM 20 and pahole 1.32:

  ./test_progs -t log_buf,manual_load

With only the test patch, log_buf/clear_prog_log_buf failed with
-EBUSY and the getter returned the old pointer and size. With both
patches, all 10 subtests passed with no skips.

Codex assisted with implementation and regression testing.

Link: https://github.com/libbpf/libbpf/issues/750

Haowen Deng (2):
  libbpf: Allow clearing a program's log buffer after object load
  selftests/bpf: Test clearing a program log buffer after object load

 tools/lib/bpf/libbpf.c                        |  2 +-
 tools/lib/bpf/libbpf.h                        |  8 +++--
 .../selftests/bpf/prog_tests/log_buf.c        | 33 +++++++++++++++++++
 3 files changed, 39 insertions(+), 4 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
