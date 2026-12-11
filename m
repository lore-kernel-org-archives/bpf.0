Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005038;
	b=kHfugmorq85eAhGW38om6G394+7D7n+/OUU91RqkaC3y3Xh7sfCsM/VBbzHjcCHnWo6V
	 sS/WdLeA07czyea8Wui6q93UmzXeCqvSzlA9TF/5/Tyq2XH4zPzuxJlWtx4UWVJW9WZyY
	 65uVz+v8QeI/6hv8/UvLZuWloOw81kmMlbbL0LydxgomuFmIDJzVjusf/MRS6CL2/Akdj
	 1xOUp7NPJHGfGCSbi3yrwYz1uJ+aiHsgcpHHZ/y/VcjAkyRbWmaSbwX04ELlVCTtq69u3
	 rKAvo6Fee/HQKWO8Kn+I/4ndX8UAeIN55MuW10SfHNHb0orzp9HLy4m1s3NL0VqgmIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=2WDhXiR3iisBarp79yyzhXVhyb3vUeJ/jD1TiXNGi0c=;
	b=hzILONYzl1s47afE/SnnE2mDBGSzJtIj10IE48Dw6NwHT+uPfh8+BRr8kZWuZgdM+RAi
	 q+DSWgb/XYnLd3rWRqpVZVL0b66orpagXwrGlVY7dvgyzNOIMSxl46iSaDnP8n38pbcdL
	 g8ac2cq4vWpeMdylZ4+61IAK3PKuD4tC9ulBtpBdvXr0m7CaVTS4D24iPsGzpzE0ZE41T
	 1YSQ/AaM1FysCqRrPVNV0AwkP9LpAVjcblrco67w7NFPoiJo+izj7WIHO2cdnorhV1UrZ
	 VH4MtU4Y69dlVPGOHiU3f/jokQbDS4GzDZFuVlwXTZ2js8VoTMV61S/6HVRFxch9H6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guK0KlOw;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C402606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C402606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guK0KlOw
Received: by mail-oo2-f9.google.com with SMTP id 46e09a7af769-8644b2e5a2cso375253a34.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005037; x=1797609837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2WDhXiR3iisBarp79yyzhXVhyb3vUeJ/jD1TiXNGi0c=;
        b=guK0KlOwCBbtnK8M8kW6l+5kAqK2W+HV/747kaLAfhEMEQByyWIPxCLGt75fIjrikx
         d0NDmebgDwagwV6oTexy04Ado7/iNem9ETwi7hICT9fReafAeKX87oT6EECDry2/7yUk
         2sL9CWw6WKE5F11Rq+Y9KC4aIsmxXZYEXd7JVTWHh1lx2HtHzFKpHz59I8o6P+jlYhPK
         tTf0KPpiL1238OA+PGFZceLqY46gyowmwIDHxMLAmJ1kZ58MkTBgDPskdfiDE0ij2+Wv
         9Z74bt2tfAjZ4II5Ipm4ObQOOe8IIPyxFNJtfyLQ52QrMKMtK+8R7nf3dXYztJBrrWUB
         qi9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005037; x=1797609837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2WDhXiR3iisBarp79yyzhXVhyb3vUeJ/jD1TiXNGi0c=;
        b=L4OzskISTCjewRrrmRJdcyvm1ZnHkIhuInLe9vYJaGE2qUnrL9u+kPlIIK3H+nWsao
         wpZQpffdiChAbAsQwQK7akTX09blqGYHsLN8jHfe1/vUaSeAyNMWIki8+7qUuLVBZcal
         iBGlYoFBPgRxXabyCp0f/M6adNOs7JZ7uOaiuvJbJjR/MTWaAhx//rVd3YrgCjOHbTpg
         Gjde9tiGEkBXYy8IunLTDUCECqivIXnF/v975knECcpzeif1IaYJxFjQF7V+4W4VHW1l
         kyspUolKH349a2cH8ZkN6UyBsc7kAD6h91AxarXAQYDAeCwCAhWmd6C+g5EJ9m8G4AQa
         hVFA==
X-Gm-Message-State: APuU4Z840CWm9G+2A09zWNRBnRnx3LhzVkbXE9JKJAG40lsv7javfy57
	MW6MF+C7ZSNIlBQfynlC6hHf+owJkUDV1GUiPhXA2bueak9dffRpt6868twZuQooRS8=
X-Gm-Gg: AZFdTZduDCrpxSgYk6j8Z2mZdwFYWCqaKvZfur4ShMaPBqG7jUEOqlE/zwU/9YQ5zSi
	HbvuoyGm11qFC2za4QQh6hXLVxsQBekY1pMPkerAI25675L8IL1yUHvALPp7mGjxG472uG6pgNa
	+qVGIukDKb5e07mWTKjSuNDGEt12Z2b0fN+hEa0pq/UiXevetVPjmFOBQf7wdDFaURxbIZBCLQT
	1/tHnsTO2bXDwX0p4v5285xeGG53yt7dhTSjDwLahHuGMOxyhN6IIzZtEZD+9tU6TU7dmPxPtUH
	CuYnMMyKXl6wbRx0yZ0IHtjAXqmKv1sGoDGkwwvLZjb4bX0SE6s6rl9brGTNIlhr3eZ/nDvzxUA
	Zdl4Wt23ZkX6qIe5k9TUESuOAzN9Yjdgo/tkkwqxglpg9gdojzCSFsN3dYkG1JLebF/dl6r4yJE
	Dn40oL+qFv51+4j9GSazL9eqL4GzxiQqLYVobwgbj9P7xXxb1qayxVI5HuVA9s52FMBmZUETtkt
	5V3VVkVdLckwmg/PMCJNbgCwEmZYFJWOG0fyzCHO33QnUO+bGzVpHGfSw6CLgszil7wptcZIqGN
	Fzj+vbzK6Hy/uJcb4wZ+fiz+HmhWlIRkcHHhrZmv1sR0sciTE0dsdIqfHQcNzwNVT8RdtLcUaiA
	CcVQEBTteAsyVZOGWaV2qSejnNanOVcuz3qne
X-Received: by 2002:a05:6820:f02e:b0:71a:e0bd:acff with SMTP id 006d021491bc7-71c4ceebfd2mr2138049eaf.30.1797005036928;
        Fri, 11 Dec 2026 08:03:56 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:13::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5069d33esm2275182eaf.2.2026.12.11.08.03.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:03:56 -0800 (PST)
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
Subject: [PATCH bpf-next v2 00/11] Follow ups for cancellations
Date: Fri, 11 Dec 2026 17:03:43 +0100
Message-ID: <cover.1796973424.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1924; h=from:subject:message-id; bh=GptYE0ZiBnFa3i5BkPlB+W2y75uAkAWSqdGV+4+FJyw=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVt6ccGuRVe7Vaer3bl+LufRRPmPGWKCFn5G389xt5bN4RT6 bCPWUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIkolzEy3JS0T2URiuI/e/DzXDMrxt XrIzjv5gbMFpFJkmkKTHsZzfBXSkKcI5rFtVLC6mY5y9+70y7xdggoVL1ZHR1deiTKkJkVAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A bunch of miscellaneous fixups and improvements.

Changelog:
----------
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

Kumar Kartikeya Dwivedi (11):
  bpf: Try a hand-over when a frame holds more than a pad can release
  bpf: Don't repeat a pass because the main program can be cancelled
  bpf: Mark R0 as a scalar after a void global subprog unwinds
  bpf: Don't mark R2 live at a bpf_throw() call that ends a subprog
  bpf: Don't log a limit that a failed pass did not hit
  bpf: Keep the cache of checked unwind labels across passes
  bpf: Fix the reason logged for a callback that cannot be cancelled
  bpf: Drop the unused state argument of sub_no_slots()
  HID: bpf: Fail the operation when the kernel cancels a program
  selftests/bpf: Fix stack_arg may_goto test for JITs without unwinding
  bpf: Raise the limit of releases in a landing pad to 64

 Documentation/bpf/verifier.rst                |   2 +-
 drivers/hid/bpf/hid_bpf_struct_ops.c          |  18 ++++
 include/linux/bpf_verifier.h                  |  30 +++---
 kernel/bpf/liveness.c                         |  18 +++-
 kernel/bpf/pads.c                             | 100 +++++++++++-------
 kernel/bpf/verifier.c                         |   7 +-
 .../selftests/bpf/progs/verifier_stack_arg.c  |   5 +-
 7 files changed, 115 insertions(+), 65 deletions(-)


base-commit: b44c1fbc3808f72bebf59bad1cc1a00594b7d715
-- 
2.53.1-Meta

