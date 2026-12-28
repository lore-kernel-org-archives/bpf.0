Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498617;
	b=5mpsA5s+UMklqB5ml9bMXY5gI/1mBT0xKlQBgsSJyxP21pJg3ErBcqw3aBOl+udyX+Nm
	 oh8Z/AEX+8WfUR/y3ybKItRmuHJ8ttzb1+XWf6SNkLHYxpfKbS26ekCsEEav2zMcTjjpK
	 34VnI/7b56JYLN1rMqXM2PQGkVss19no9kMc/Zdsl539lC+YRL19clBqIZHalsSen8j5k
	 IwivEuHjpn6fzVbFQNDCOJP8xzyVp65/v755/zNZPXyABuxVNbzZmUvMHXQnQ732B/ciy
	 Jm7sTbd6vMA4Si7bzCdQ8ILnebmOyQxt4ZZCzfvF44GjseKLKILktBnsyOUbM5hRPwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=rZ3qsDhxsB19rKF59RttisFJqZ4RVTflG0OSa2LRxCA=;
	b=PCbMu2DnWQyTf6kN/nsnBSyKsUf0VjqkoHmn9L/sZdRzfQk5Vnjk14qz4Xb4suM/gRiR
	 0vKFwSlO2f2k4phsH8GHGyRaoubbkwshiJ5MeNDjAtXFKKFHy7gzcoVn8aALqJFWwGDc0
	 EP4ULrVny5uHMFPSNtv4XH2JlVm8qcj8fgGOwOyLC/gLZT2/ybMxoPot0bkSHD9Y7BZ3K
	 3T+MlF50kYLkGI2l52oz61r7MqCluU+xFUZrDsqeGP0YAABqJn/w4U3fcTIrVAacAuSJ+
	 MRx9sltJSBnc5Ze7yMatgcry+1cxoMaKu/74Fvn5EZ73XJ67Lk+TNr8rjBIvbvf3X+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYmPvZ1n;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6217606A684
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 22:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6217606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYmPvZ1n
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f1cbd04987so1678516e0c.0
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 14:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498616; x=1799103416; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rZ3qsDhxsB19rKF59RttisFJqZ4RVTflG0OSa2LRxCA=;
        b=XYmPvZ1nU/q600R+ESgz35baM5dvXYjaSNTVdapC41wL9r0c/pMYscUhnXDZUE5X77
         Y9zmguvv3hREy9pkGBePZlzi/WPaFUxemVWiH1VZU9uUAkNsEjER0QOBxnmHGvYbRAqZ
         0cI0E4Je/hbh+FgsPFxcs5UmrSX7fpMFlhHf12r1qQ6gQRd+vd2aiudjFPC3AlgcR65c
         zZgg67ERZuPPhL3qpdkKGU5x1qrCzmqsq9o1XmtWPXEj+R2C5NQru8hTAhJV1EngGf5T
         zxA/nYRi0wbdz37qveGs//1kq54Wug6ZIQ11X/j3iL09KwRKP9CXjd0hQR+U57wjHHJ0
         desQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498616; x=1799103416;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZ3qsDhxsB19rKF59RttisFJqZ4RVTflG0OSa2LRxCA=;
        b=L0JKx3O+k0PKpISbbTbc9prp31g2knf5Tz8FeC9FDzcAEGLlGtAMQ3Qlqfj4JzWNsf
         0IoGi7o+qsr+/sTmlQn0JyAoVvxswKHjTCgTFxfNC1Xj+xtSDDQEqUDensY2s4ymlSYT
         4Iurb6a3VpXQohoK88jgBpc/NJK9njQE4reQEVErdcgKEN2Zc7wo4EA7guytZ75xXgGE
         kq4gihiDIHtg6OZJwcSzpnatdDj2Sx1fm4Xgva6pQIXWGPToU5s8vW1qCbTALq0Oq7MK
         lNy87L7OxWG9ECkxz7ApXn/qTOOPS71o5W63rSPidgE6od+s3jvKMy5nG4lWG83/h51k
         pljQ==
X-Forwarded-Encrypted: i=1; AL+hErH/gZPYsV+vgY3zQPMOh7MWqdhbwyzUYH5XDqrXN3UMTQVLDqGvr5sj+jmpgx/F4+Qltp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWe1na7cu1kyt8kzQ0nGmy1+AEbNovs3MkQLhn2fZYB0U/7hqJ
	x1Unfcx9NQ6samjsypo6uHvkgM6RAufPz+OeO57bzBeqO3xrW3bM9Zv5
X-Gm-Gg: AZFdTZeGPAJCNWjgrWj99S1YhavS7eRVKb9m/a4vO9mZzLW8XThv67Lpjc2BImc/Ior
	R0hXI129gzE3SUTcvL9AFQaCk0o2vXXHf3ztvVMY3ME7ko1F1yAaqDBnLAzftMEFaDidrwn8NdE
	gJEReI+bX5zeMwmmJQ8lI7sQwjOB1Yrzw+yCW6gZB/DhSZvBMP6LM2Djh1nRWT/M+BGHZhKtBNs
	7CKNm64XnyXZk1jzwIRQZuaSZithDJdKopus2sEbEYY6s7qS48unilyc+WMYjXxeCTxu+dP2gO4
	730T7ceChb5AdqBrPU2pxNAZr1fvlCPTF+BX7U3K85/uQopsPOb4DCDBr6dkI7UTMqPJb/ynjMa
	Cc816tgj7sqLU411gVXRpJlhzCCvxm7XycU3wWiyacuxzqzSiDnwMI9s91UDpItrA9Q3uyjVEAi
	IXn9dNY4+P75kOI4bff76lcEVyJj2xhgySQsTHzze/02DGHTkD6/9BHHdS75QM0oF6CTHk+bHNR
	qPOekt05NfcTT5hJukFt5MhEy8va0yqcpULkKZ4yZrXn+4zCUV+Nu/26i1QR32QBza4TtBRkR8w
	qVFHyks4ufStCNYOt3rWP2W6QYXPykopmw9IEAZvHSfbxk4KozXcEXptyCrmd/1up4EQ0rP0qeY
	smacmaHrN/juRGIhdlw6tas9PR/D2Lv6OFqZbZ6V1+llHnisWKhywSjhSQZ0l90UL1UJQ60+ySA
	==
X-Received: by 2002:a05:6122:e225:b0:5f0:42e1:d0b3 with SMTP id 71dfb90a1353d-5f1f4b88ad3mr5645189e0c.11.1798498615695;
        Mon, 28 Dec 2026 14:56:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f20cbb2595sm3457408e0c.3.2026.12.28.14.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:56:54 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 14:56:50 -0800
Message-Id: <DNWQJRNPT0CT.2QEBDYQEBAQBV@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Henry Qiu" <linux@cbcicada.com>, <linux-integrity@vger.kernel.org>
Cc: "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto Sassu"
 <roberto.sassu@huawei.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>,
 "Eric Snowberg" <eric.snowberg@oracle.com>, "Paul Moore"
 <paul@paul-moore.com>, "James Morris" <jmorris@namei.org>, "Serge E.
 Hallyn" <serge@hallyn.com>, <linux-kernel@vger.kernel.org>,
 <linux-security-module@vger.kernel.org>, <bpf@vger.kernel.org>
Subject: Re: [RFC PATCH] ima: measure BPF program load attempts as critical
 data
In-Reply-To: <20261228084816.60894-1-linux@cbcicada.com>
References: <20261228084816.60894-1-linux@cbcicada.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 28, 2026 at 12:48 AM Henry Qiu <linux@cbcicada.com> wrote:
> bpf_prog_calc_tag() already clears map FDs when computing the program
> tag. IMA applies the same principle when measuring instructions: it
> hashes a copy with direct map FDs set to zero. For BTF references, zero

Nack.
LSMs should not parse bpf insns or keep their own copy of
bpf_prog_calc_tag(). That's a layering violation.

> When the hook runs, IMA records the event as "bpf_load" if the policy
> selects it for measurement. Since BPF events are critical data, the rule
> "measure func=CRITICAL_DATA" covers them, as does the
> ima_policy=critical_data boot option. To select only BPF events, use

sashiko is right about the cost.
It hits hosts that didn't ask to measure bpf.

With ima_policy=critical_data a container with a bpf token can now
OOM the host. Every load with a new prog name adds a record, even when
the verifier rejects the prog. IMA keeps the record and doesn't charge
it to memcg.

With ima_policy=tcb IMA copies and hashes the insns on every load.
Then it finds no rule for bpf and drops the digest.

> To generate a reference value for the insn_digest field shown above, use
> the instruction array the loader is about to submit via the bpf()
> syscall with the BPF_PROG_LOAD command, after any relocations.

This digest doesn't identify the prog.
libbpf patches CO-RE offsets and kfunc ids into the insns,
so the same prog has a different digest on another kernel.

Different progs can have the same digest too.
Take an unsigned xdp prog and add one BPF_CORE_TYPE_ID_LOCAL relo:

  bpf_check()
    security_bpf_prog_load()   r0 = XDP_DROP; exit   <- IMA hashes this
    bpf_check_core_relo()      r0 = XDP_PASS; exit   <- this runs

libbpf loads progs that share a subprog as entries.
Every entry gets a record with the digest of one insn:

  bpf_prog_alloc_entries()
    eattr.insn_cnt = 1;
    entry = bpf_prog_alloc_attr(&eattr, uattr);
    security_bpf_prog_load(entry, ...);      <- entry->len == 1

> A future BPF change could expose their digest so that measurements could
> distinguish programs with identical instructions but different signed
> map data.

No need. A light skeleton embeds the loader insns, the map data and
the signature in the binary.
IMA can measure that binary and the signing keys today:

  measure func=BPRM_CHECK
  measure func=KEY_CHECK keyrings=.bpf

Use these rules instead, and let bpf-lsm reject unsigned loads.
See Documentation/bpf/signing.rst.

pw-bot: cr
