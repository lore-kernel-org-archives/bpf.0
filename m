Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496707;
	b=tAgqcPSkfGeriWmpSycwWgGIDLF82RdnfCrbfbDekp2HoCIaSSFZ6JYavHiVA03KjxCb
	 Zcp0MjoI35GKe1/SVtNHBP6M91ULOqI5a+v+kAKkeoZFbzDuTKeOZkYfiNnm8GLOlEs7d
	 y60OeLSXLPMA56Ri1j0+f3AtYSqnFwqT1m7ejt+JBq3UhoYzf368dxqmRJlBQf2Ez1ssz
	 DYBSwSEezVIlYx0K7qdPN8nRHoY9N2QPyI9TS3nZR2NjL8iX7tsHIL1NtWuZ6t8DuTwEC
	 EgcHVV+vceYIgh9oGckKI0PRcVU3xW+63UsjvxacAUWxTr9x0vcYRpcutjKq0iMcH8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=p7xCPRNUaR8HU4ePw5UJwy7WwP/MWoWiNa3AWmIb3Jo=;
	b=anHGY2TEhqM82o9v/Lqmov/MdX9mYrD6PDM7Xq7X1DXlFgpM/2N6fUqRueNId9YlJZQ2
	 /DGjdiKin4MUHQNRPnnRLnKJyIHtM4KSVJG/WHLpztUnZo7WSY+m4VwkJcHqVxYjAMKYx
	 85xWm5dkeUAhUjVvEkqkIcYnH3+Whg9yxYiRHC1sSL1HiS5Vje8uz8QsaYhFuWSyywmLg
	 b0sqLDbz8bSHdUVDbz0ivqdUMSnq9OM7HU1mrI8eb3m8EzUBDzsniIY2hv/pnVRyW1rsI
	 EdC/LUqKPmexj9ig+mrAOEjMh4VTJrwlT+G3ksAIlnfTFfSHdSV124varr0ocyFOc1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KnnjxrH3;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0337606A68D
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 18:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0337606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KnnjxrH3
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so15399685ad.0
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 10:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796496706; x=1797101506; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7xCPRNUaR8HU4ePw5UJwy7WwP/MWoWiNa3AWmIb3Jo=;
        b=KnnjxrH3FNPm0v09J5qdZhgoGPcPg2xM8LL70zCYf6sj06bRWF7mr1ONhubBzdjobG
         0OHHLxC5DREvujT1rNWiILLnlqBN8VhWaHO1c+bON6zu4SBDZtlBWKF50Skig13JIXYI
         +F3jOLiWLxObvGgNMW/yi8JdY7Nadjq43CCb+yCbQWDyvn1Ryo6ghZI8PE5Ab8GX8xi8
         nl/17sSytWmO2NXzPRWG5ZzYLt7xqM//ynTothvWM8qC3fthAiaOC6QRZMkRlhi6nUvS
         fN8UPtCZEEjJwikWozJWVxK/4phXRw8YN0ItHfoshHhEeT3IbKn5j4vf6BuDXtzlgi4F
         2aPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496706; x=1797101506;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7xCPRNUaR8HU4ePw5UJwy7WwP/MWoWiNa3AWmIb3Jo=;
        b=vwedz7DAsgJVLIjMBI+W6TRrH/BHCknI34gqnrEt4nS+NGv+SmqsX9/b1kmFOuOOsc
         PEOz0K5z9O3s7F3+EBossIaSQ3t6dVWdWvD91Hy7uPznHJMgwrypUoWrTZJZa8c/qjBT
         uv0kzqWc7MB52WdMSSTrLf2DVD2XcbzfMdwragpkkihcBQcgpFj8CfMw7X5XlxERo4H7
         dl0ufYlYz45X9sOCC4aUw7gm/lx9TfQljzUuk1bNhfVtWgJhDxBKWKumPZ2mQgllEtJg
         q2z/kljHhVUghuhxyjuTwr1QeAjqlhZs37yiTdJANwrGq7buE5q/fpliM8CTwVlzMros
         Y1RQ==
X-Forwarded-Encrypted: i=1; AL+hErGIMYri0IEMSNOi+T+8nQoRoiJzqlfEyh9oTzbOIZVpktNb0sc9GNGULHq4uLtXkC2//3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNaE+YjF1933J2C+GtU1vEOiymgr42CeM6f/KMSnLHO82oqZSX
	VimioGqTlmkK5VTsdOrxEWLsbzFf0yYui3yWZg/vn3hqNeaFQtvjHvqV4m7f+TIwYlfI/oq1M8K
	YHVFq8CT9TzTgw5RSlfb4+Msd2e97eQ==
X-Received: from pllh4.prod.google.com ([2002:a17:902:7484:b0:2ee:11d:7853])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f64b:b0:2f0:25ea:8faf with SMTP id d9443c01a7336-2f1ba1a4a1fmr59301905ad.36.1796496705874;
 Sat, 05 Dec 2026 10:51:45 -0800 (PST)
Date: Sat,  5 Dec 2026 18:51:45 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205185145.681529-1-zhenwenliang@google.com>
Subject: Request to backport cb339ac61d72 ("bpf: refactor __bpf_list_del to
 take list node pointer") to 6.18.y and 6.12.y
From: Zhenwen Liang <zhenwenliang@google.com>
To: stable@vger.kernel.org
Cc: Kaitao Cheng <chengkaitao@kylinos.cn>, Kaitao Cheng <kaitao.cheng@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Please consider backporting this upstream commit to 6.18.y and 6.12.y:

  cb339ac61d72 ("bpf: refactor __bpf_list_del to take list node pointer")

Besides the refactor, it turns the store that clears node->owner in
__bpf_list_del() into smp_store_release(). Without it, a weakly
ordered CPU can publish the cleared owner before the node is unlinked,
so another BPF program can link the node into a new list while it is
still on the old one, which can corrupt the lists. 6.18.66 and
6.12.120 do not have the commit, and it applies cleanly to both.

The issue was found in 6.18.y with the help of a formal analysis tool we
are developing that uses AI assistance; I have reviewed the analysis.

Thanks,
Zhenwen
