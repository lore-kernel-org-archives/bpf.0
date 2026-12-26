Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298298;
	b=1VCemrO9JKuTQjKb6cejOg991IDHr5ox1H2bqVLRmzAe0YwdaSvRZmczGEuNEIvt3mF+
	 Iqq5Sa5vD7LbkVdP4MGstKuqGXEl47BRaSUg2PetEWmYO4NlTQgAVl7vu0qiVigWi3Sjv
	 fQrs/ClmPHwqRFMarsUAuxNL5RnOGTMq7xNFQQsD9sy5t9F24voqU7+ZWXqP+0yvOGHUv
	 jrx4kJ636udWWYtuBDaDYcpw+ji4VDhQqaSmBSoU1nNru+MKbeLgk7lqTAGGb37ffOMUl
	 EH6dqykWzmByk3EP7jrA+p+asN7ZEJm94gm9U5OwISasTEPy5vSOoMDxQbq1B6HrKjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XbLWH+VBd8uEE4tXPsCaw4yZudspcvI1edbxllAV1Zo=;
	b=s11D/debkJ7QIDl6C0zF2fewbnCAngcebGF8cXHFct+EsRZgJy/oxgRKIbS+U6zaDZHp
	 C78/OVWdbZL3urnBIo/3ykGMBkknaij6Jum03FMNSJaOiwlpPLyzgKPL0shbmCeVuMWYW
	 CMceuWTR42ZyzZo61i7IJmqrIvzmfvlvuIohxprcl/umbsWsIgWPfAsvBvhA0G8iyrKSz
	 lRjHSDFzD7ok/hDFdrL6ykiOBfQ3xRqSgyVKPBB6cj+uLwpAleWSsNhRVoG9N1GIVVkrG
	 4MBV5shrkgN0b+lF36ydwx3Xc9RteMtyU3uVUjJDrPwYJhNBW/Z/5/HsiC4kzFQFYjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqA3tM21;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF43606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 15:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqA3tM21
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso25889725e9.3
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 07:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298296; x=1798903096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XbLWH+VBd8uEE4tXPsCaw4yZudspcvI1edbxllAV1Zo=;
        b=OqA3tM21tQ2EaSItJrBMe/Bk9uhzrMKymtm+4iDdJS6PzADafxSMZt+t+i5HA16eRm
         qHS8lu00ax+F7lLO3cWdTtsrGkxezc4JNGd7Yyy9GEF3D3mD7s+nzqyJaR6ugCqF41i2
         im/GCd64/lgTATBVnWWa02zmA+EApQqiW51+YagO5+QRozio5e4xzWIaKGqivCqnmlyE
         4Wjyry9nFZJHJKmFovIViX744EuMxctQW3xOsxru9GTHdhcM0060iEZB+ZhPCyDetBNz
         piKa3btexPbfMW7X+RJ8NdLXeF4jc4hnYwrB++m4hy5sewwIAV+v5VJhUYV5JLdYLKLz
         O84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298296; x=1798903096;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XbLWH+VBd8uEE4tXPsCaw4yZudspcvI1edbxllAV1Zo=;
        b=NM/soUFrrTxAVs74r8cWgtvVbzvGhrzSvP60/lw+93p0iYepmnYyISpXgRt8J5ovs8
         aaBpRQcLYkaARBv55OLrDUM0t0oZ8Ay0rdzF3XHvN5uZaWjIwc7zObu6AkJfiypu1d7v
         shE4Idl9BhnqRbQ0h8QzwDe0Kj0DbemeUGC8iaTUpQnnFTnMdc/6IIU/jTSCjaBO/hpd
         77TIIxJySqRX0asx3ujsqmwfOYG0kYemTN2RGgO3D3QAU8e6Q4Llhl9BzngdOzV9dLZM
         /CA1yJPegeaplt/U63mNOlGo0IMuVMiwmyc1g6JMFjOUAvzZ7/nmGGiWyWMaDetgu7c7
         povg==
X-Forwarded-Encrypted: i=1; AL+hErE9ivCJsDqr+GVUKvF6zRoARolFg+7c3UHyym8qnMWg+37bJnV+4dVqJ80zVe0z4HiNZtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlyz2+4/X5H0Pg95t00agqIj6sc5XKWzQYGZmv6eUCgypL/DHQ
	ctqJrBNQBTZglO5NybGEBd8V1I0Qj/oE5JD/ZFXNa5GSCAVABBsVdjkK
X-Gm-Gg: AZFdTZcit8ZTe0LYrEzz/NT3lbViACVcP42IC8qFcb48upf2fPaSAFGdAjyHy8+oCJ6
	GqwesayLA6XmCJ0nguXlmne0sKctR8PbYpJyo3+X3a0JuhwZzbQ04T74N+elqWPvHiIXGjXXN3D
	E6MPcviRNHj+5p4T38Fk40IzU0hh9j9ULRc7N2NPiCeGJ/lIAemCcPQ1vGms2E7axcq7KVdXuTC
	erwUr/4rdHgFYmipLC/syOEhcr1S66r0c3+UM5JrT0pTjeiau7kWECe8EzPLaGUfGswOw6hTver
	XX4bbFL6+XgdfCFnppn+ku6FIV6F5oR5WEG943isNY2oYEK13DbcX76uzbF3BF5tVJJRVAbWKmQ
	G71LpAI63lAPcF5TumTzX8ZbVfeIbZptwEgCArlT6imXUc8lL8DsFortVPfG9qI0wX/W/roXgj4
	Gg3QM7uim78supcNG827AU6/H/kPFZ56v7Wjumux38zAP2Hzin//VG3dqqZEEnpDHWyE2O7QqJL
	Z1vja4XjUkBh9SW2EtxuGgiTvrEcvUOs3OZdX3Kvr3xOgCPNqQrUhd4ocdQSNB9NYwVBLTO27tG
	ilw/qQYEMoL7shnZq2FVLSax6j/6hMa/N+n059WVkmKSV29uQV2T2X12baY2I9LW7QiYm/NBjAi
	0ysSRu3LZ9mTlzDAjSPZzLUtVzj4/HY7RkX2N
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr209644625e9.4.1798298296493;
        Sat, 26 Dec 2026 07:18:16 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm516908445e9.15.2026.12.26.07.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:18:15 -0800 (PST)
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
Subject: [PATCH bpf 0/2] bpf: Fix retries of the first buffer in the dmabuf iterator
Date: Sat, 26 Dec 2026 15:17:59 +0000
Message-ID: <20261226151801.371978-1-aaron.ilift@gmail.com>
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

Aaron Lloyd (2):
  bpf: Fix reference leak in the dmabuf iterator
  selftests/bpf: Test a retry in the dmabuf iterator

 kernel/bpf/dmabuf_iter.c                      |  1 +
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 20 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 +++++++++
 3 files changed, 30 insertions(+)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

