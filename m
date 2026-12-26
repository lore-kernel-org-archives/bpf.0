Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312764;
	b=Q/cuoDd4GPwOLHmWRyM543J9NFD+6jgab47YFTbJNFHDDpShpm9RaqyukKnUOyKxifRV
	 hu8jIV0fv92siFI4Jixs7EwVNQaSLbFhJIBvKYIhvwPm+1BzyJtJ/3KswonR/vvD5IQJr
	 G9K0O9TcqF7vRIt68Hiuq159tPggscjDArLn1HYVEhUZSJK/HixfxdlvYQ97Y1WAbJ9QK
	 xlkSAA5IUA5SLRrIK+Q++VpdEIgwHXoqEhleXOya4Sc8vG9AWdwBeeu3+riYdxePfdh+j
	 wGfPz2hKsvFYf/VBuFZ5J7jPC5UolC8TpMj7Y/AYkjD+8kijqdz2iE9vq7+K2fC8pXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5hPskjxUG1/wO+AO27jqqSF/ILhvMwP9Tjg1/Kp9Nug=;
	b=sMjpsrN5Bj4lZfuAkVo+Loq/rOxjvwi6/PsKdm+CW/FghUjYGD82UFDwjMVrxBEnH8i+
	 UFIfXstsSYTX8jQeWJVvJMUuCXlnGD6eSyb+dQd8W906Lm+J0TrVby4CA+Ght8IqLkf3D
	 Di60x73BXwsMr+7cPx01EdhVYJQDATDsxkLHSKF5xJ9MNl2f45VNVgvJVhrcycbyo4uAF
	 TK5QfIg/IhF2aYacuord5Y+aXgQiFsTFssYYFpPRDHHbCiK4osqMtXO/2KQkpwDx+MwZe
	 zGU7bOKRHA0tix4mNcJAHXRwB8W1THrxmdYoUbxK03aHJW8giRWPXeCx1Q5S/vWiN7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvxQAHd6;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE7F606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 19:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvxQAHd6
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so1357597f8f.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 11:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312763; x=1798917563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5hPskjxUG1/wO+AO27jqqSF/ILhvMwP9Tjg1/Kp9Nug=;
        b=CvxQAHd6fcLBw3KPoNJ1PIil30qf5M2QzYD8mimwyPIS/fzS3tUf0HP3jlqmkbIEWn
         tbMZr69SaRGpOcoFmTdNfYvzzf0PLJWtspQJhLrWrsylFzNjtsoyP4L/99FmL2FXEfOO
         LbjxPlh77H5M/A8FWAv8j9mpuLBZUGTgDKD9exAglcGmFEXCHf0+aL3yP35pf0CAfeFg
         4UiNO2dKwcOrZ9nwwBRQ1z2Q4M/ZhuKhfZm6VfBCH5zy+9s/tWRsWZ+qKteYvLmzXgLP
         Cs7B652EHQfd1wcXsCivga2U7XoT/8EF7l/wnKINused3hWNSITjCpj7fPM+BPpI0H3d
         YPQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312763; x=1798917563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5hPskjxUG1/wO+AO27jqqSF/ILhvMwP9Tjg1/Kp9Nug=;
        b=zJzUm8UVSYkJCGzR531RA7OCeIuKwkrf7HjsgwFgEEuB0LSG1BAK9MJCeDjIOtCtGh
         DDt1McRWZSzhwGgEun+vMEBH/W9Si9L/mtv6h7fLTFjCWbFAD5ucM26utB62moKFzVvA
         7TgYxC8rqJKIy8G0/m0wf4EuzR+vYVFJXkG04cejHGJk1YXOcFvJWotxspxoVBD5BYCG
         94K2BZuPEoJyNNMgrwDnzG1FgQy1RzR4LKvxxbtR7wz/pQqARSAEm8C5eqdBf3/KG4sy
         34l3Rmr+tvUojj3Q6h9EgeTXVnFwJiZcR1Hf9qxYDay8p7rx91IxD+CabmFCofUXe/+M
         zU7Q==
X-Forwarded-Encrypted: i=1; AL+hErGcfy/9ab3nwMJLrvqGRRC+4SpYyeVrZiQOtcvzr7741yidumipCeKeTPhmuiY23nl4gc8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3YSCywh2+TojKA5nY+4zkK09ePtXwU0vpsvljkJ9JQSCwR8DW
	tvyBnc4UWn6HpWL2C/0M1YYnOOF/j1+zhtXwIheaVVa6t7rnhEgl/P+j
X-Gm-Gg: AZFdTZcEcTlOMiotCyjYDsrMs088DZj/fOf6r2y0J3Kvt0WUVwYfnT3i+/SWkgJCl0s
	SaCTXnfBunJmSuTo3oIUu/I1T8BTVFdURIt8uz+Pz8JAAvWg7AMtwSwq3TJNxAlEK0UNryCL0vv
	EKQssPFi+9QLLXFlBxaRzOJNnBiQU1nm7J8w75lc880nvGftE3I/yQa5Gso2VHAMFzzk8KNyh1h
	FJRPGLYxcdysyB8zCzdoDgsO5LGThgIFyhnuyQaX+YWSKA68pl7wHaJdif/W4o1V/Ti2UPYJ/Ef
	+gcfzAXZlVnKL6rYZTdyJLWOClSJwiSqXtng2eQJ0axC+fjjp8MPujLAsMLjYYG1bqaK+N9l4uo
	iUx88uF9vAE8pZQMbKtqYNFlHd/BRJo2HtXYDpBHrVZQCg6mYUMuIi1tigMKZF98/Ux9THezWVT
	oJ+a3rz7iwCWbM2YsYd3E3CCms2PBhy+3qUn0x5PlQCk4PI1oftq4M6ciKf/IvX7C8C4G0UjG/+
	mzygsa4ACJcp652WzWz4Gc+8UyrKfxH6CTy3aXtRL4yz8rAuiem2+gUgXt7bummdsPaoOXsVS8m
	qgcmX8+dMnyTz7/XkZEPdfeudk/xSkS6zn00/vXJovtmw70qDAIKBQd7JybzhDwxbEBT+L6YD6q
	HHu3ieFZk66LrikIeNLAdRNkliu1vCti4lJHXvY0xVErbw+nZvyQbd2uD
X-Received: by 2002:a05:6000:2403:b0:4f1:5df5:4801 with SMTP id ffacd0b85a97d-4f15df54a37mr6358231f8f.17.1798312762845;
        Sat, 26 Dec 2026 11:19:22 -0800 (PST)
Received: from al ([2a00:23ee:21a0:712:7c93:4d67:a40c:a0df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm42087355f8f.6.2026.12.26.11.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:19:21 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: "T.J. Mercier" <tjmercier@google.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Sumit Semwal <sumits@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Qiliang Yuan <odys.yuan@gmail.com>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH bpf v2 0/2] bpf: Fix retries of the first buffer in the dmabuf iterator
Date: Sat, 26 Dec 2026 19:19:04 +0000
Message-ID: <20261226191906.37326-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Aaron Lloyd <aaron@iterationlab.io>

When read() fails for the first buffer and user space tries again, the
dmabuf iterator can leak that buffer or output all buffers twice.

Patch 1 fixes the iterator. Patch 2 adds a test.

v1 -> v2:
 - Patch 2: Check that the retry reaches all test buffers (T.J. Mercier)
 - Patch 1: Add T.J.'s Reviewed-by, no code changes

v1: https://lore.kernel.org/bpf/20261226151801.371978-1-aaron.ilift@gmail.com/

Aaron Lloyd (2):
  bpf: Fix reference leak in the dmabuf iterator
  selftests/bpf: Test a retry in the dmabuf iterator

 kernel/bpf/dmabuf_iter.c                      |  1 +
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 23 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 ++++++++
 3 files changed, 33 insertions(+)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

