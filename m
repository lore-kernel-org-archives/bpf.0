Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305256;
	b=XUsnrLiJJ+QkOfuyccNThNYOZHNIwTcMdcI5ihD2lOLx239ftT4haFGPfb2ySFYHrt0k
	 EfJy4HG541Njy3c5VAl/GkMvgyxkGh9g7PXepIogf9X4bNgnvXGBY37g9Zc6YkZlHeEj6
	 OU/MtrVR7zbyRTiYJq1zrPRQ8t9cXxXnQ44Cp0IQo+8ZN42/8ygr1RZzAkkESxQmf4ukO
	 dOIbdMRzhyZqoWoJmmVOYt7H8kykHwku7Jm3FQp/czwf/oepMQvaj9nBU5dnd84a+a27V
	 hFy18VeJVCL96XS0lIDgD6j8NkQy7wzfHCpAWiVOXyO0JIgXtdWYguxRbAWEkHd2gCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=EPISRN0mCg2Uyju3UYymFOuyqow9uhIsPuPwxk079k8=;
	b=qzEAKPQAugzuYoDiNnhigqAoI68qoNqOHwEHTSnhgn9Dxx/sbWMmF2v2UtfgQ1D7YPgt
	 SM65eKq3s9oMzHhWo5Kx6+xB6RbB37N+LhMH/S5aDFGBpf67iuwMheiIqLlASgqJYtNkz
	 1iX66l5P1g8ZT8iFf6+vw3+9mRIxKZ3V2kfi+i3CAPKC2LqWWTgcm7GdadGwnMx8CFHzz
	 F3sM8LGNBPz3KPca/+IMvApFNdTQHRSg+ZJRt32Agzt9G5TPHy6LAwb3M+WaaSF+U+1vY
	 brtA+z9oobfClgeibSR/tKDVY8j/Y5UfttN8a5fTcCvhZ3DOkpsCPw7KZVOnezeACzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VifecRw5;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E11C606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 17:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E11C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VifecRw5
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so37883015e9.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 09:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798305254; x=1798910054; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPISRN0mCg2Uyju3UYymFOuyqow9uhIsPuPwxk079k8=;
        b=VifecRw5sIBMhPHTjfhTNB2BDdbMi+HHGpW5knKXn2GCvt1aBtW7cqNLxgkFVQSMmz
         yjdGk1+09fj/BXqK2w4kIf7vSu9dMxOwjiO3JPgbBBWEIxTOjRHZxrs1CeVeyMeBudyh
         9Kf3Fq1c9EmGIDXWbnBiV0XvzhvAs7mr5Z9sk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305254; x=1798910054;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EPISRN0mCg2Uyju3UYymFOuyqow9uhIsPuPwxk079k8=;
        b=tha0+3Hh4sdC69eseUyQhsEUzqPwWh1i4wVDbr95ewjXE4uZEJsUSfDG8JpnDEtRgD
         RkX6fhNQ97yiyMxLaRPW66YW/T6b4g9PeBEHsEvrI+CEID6Nw72+VwsyfjsUjk6lSHhY
         NlY9obfhJYFYM98mr+OSdIhDf7vVzAmGvQYA/xmO4Sk1peTLPWaKB1hHkaUYtmsXGyzj
         2jpRR/2SI9y3Z2TXzdLKdWlv3UDkofuMj9z+tL3P43ziUHOIXMdcviv9qXoDyEflLj53
         CnACOxPoUp3DHUn5dPrWc2LDdE0jnAAE3m2JJbjVDUhRXIheqemZi+iPyD8YZlJM1HcJ
         WtKw==
X-Forwarded-Encrypted: i=1; AL+hErH2Q9Zv/q1QHDOEEh1QsaIb+LKciYjtnuo+f10nyWV7qq2/XfubYiUnIa6Tv6wftBd66a4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKgRqGSnFzue2rYyP1JGSdcEAh0vQAlsUI8xRzQGHlorRsPSo3
	aZ0UQpOQ1/geiAeHYZrRAfasb1okY++sl+5n82n951pbHpUq8KHI+HHkv5BaIe2Wevc=
X-Gm-Gg: AZFdTZfJN7JEuzCB3u5pzS5lkVKZN8gZxeR0tXuJGgmz7GuT26sZA+lkJ4ds/TOValX
	9KDpi2HpKLSpUR6/HAKESTqh/YPl6NZ/OsPrsYR2vw5FuLJc/D4BRsYRcGtW/lucXpA+E648uoo
	aj/3KQXErEPTR37JpIwq7xVWEwM77syhN+vx8hjabGyKuRmLjWzS1LtXVKeWIjPCY+FZMzUuYDW
	chXEWpj4WtU9g9K7jC2XprUJJamvTtC/oJpCUBN/rUzYUTvyWYsdK7xYVTSe07Mh83TLVFe9rV7
	Oyi4mAgMwzqCkughIbXs6IHCa6O78SLb12Ga9Lqrg/rpfNrPPtYokJ/GyN8ubentn0+jRYtAOlW
	U7mdugb3q38ep6vbogPREXauU3xg+M4bynFBkCNIO9WXucVYJYPse5btza2ckb1J5rzE8v1MBqh
	NaIDqtSgRJCgAmojFkNzFuBEZFeCbET81/g3YGNRNwN0LqBD+5+K836VEIuTdDTFE34yAfKxvwU
	4lcuCmTfWVmBqHaXBjlSvIKusC17xZnHoo/Bri9+jPn+pymgNnWO3HEfhqkO8KyNY0+gQsiC8SQ
	o8UK3PvIcPZXu3LZSlj25PTNruJClmeteI9ywyeDP0rc6DCZZs2BoMNi+k+xHfhYdIZtxusr+ij
	j/9hW14TI6sKzmR068pdzu7hhTTIdo431tHuLPVbTnyos8qFU16/fXJFG4RY2LUnJOjU9e8RTiP
	HsDhQGySgmFbqhXMNQtdNKOyok41Eb4OWLh3IDEj7J7DDGIDndEE6mimKPP5/0PQCGU4Nnawlzc
	0RLrB45
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr261411125e9.13.1798305254050;
        Sat, 26 Dec 2026 09:14:14 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a03::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm179567095e9.0.2026.12.26.09.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:14:13 -0800 (PST)
Date: Sat, 26 Dec 2026 17:14:09 +0000
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, John Hubbard <jhubbard@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	bpf@vger.kernel.org, kernel-team@meta.com
Subject: [PATCH] MAINTAINERS: add FOLL_FORCE keyword to GUP entry
Message-ID: <def34702207068bcd57ae7471aabf135a128ac2a.1798304455.git.chris@chrisdown.name>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Commit 0efac50f3e2e ("bpf: Add user memory kfuncs") recently added a new
user of FOLL_FORCE without GUP folks copied.

FOLL_FORCE is only meant for ptrace and a few similar core mechanisms,
so new users really want GUP review. Let's add it as a keyword so that
the GUP entry is picked up when a patch touches it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..e107b11f07e9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17575,6 +17575,7 @@ F:	mm/gup_test.h
 F:	tools/mm/gup_bench.c
 F:	tools/testing/selftests/mm/gup.c
 F:	tools/testing/selftests/mm/gup_longterm.c
+K:	\bFOLL_FORCE\b
 
 MEMORY MANAGEMENT - KSM (Kernel Samepage Merging)
 M:	David Hildenbrand <david@kernel.org>

base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
-- 
2.98.0

