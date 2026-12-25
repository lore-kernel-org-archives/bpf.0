Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209940;
	b=j89P1s9/E2CSuBGaFBntUK0l2qTMgjSkQjMcX1DAMgZMk4RSAUitFv4dYfyt5qpTg6Kc
	 S8BZ6Ip65gG5924VOaxMI4PPIE7dFvq380k/CX4Rb/CDxqIV13KjU8hp3auijLbqxeSBQ
	 JBfATVl9ZqKUftJtGUfst+9kcXZfDvEf68efQGFovI0P1bC+orQOle9Jv/9NJxnMoaPUF
	 6StQwV5AZF7WNtGuRxfNaEVUoTLqZXeL0FhrxHeWq1eJlO9JirM4HJz5hVThWqXubrvEG
	 6YSo/osWr0a+V0uxD3ZjTwsj/jzKVCMAING30+HycuWxej8CiiGU+5S7n8xS6WS7jIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jUhQXg0Z6JHgvZKIjb6YX1b6PXgPbg6PXMeb3Lw8xNk=;
	b=yrZyLDFVAXdXzTrErSr00D7egyN1Dm0/SzavDBwMMJAw4uyXhGAhLZrN6/G2/R73JSbu
	 mULrkwC2vVWbM0ZylLCI1iLSpVbLVsEooRqJ1b8CoNk9cOGtaL9glTlmosZAu8vMKdjso
	 780K83m0Kgmk0V76J8OWDC8NXTwIZ+TnjYxotG90UXzbkLs9n3vxGchyAHliiq9Z4qhL3
	 7wOGBfpAhXTWdxX2mK2tfbs3gAuopCwoP92h3vwXJ8ojqQRdLOcTRzHbmbaHtRIBNrnno
	 unP40Fxtfy9Od+p2DlcZ6LiO7e16AgE7ZcuXhpRDL1GUNWc3WjKWIH78HVQ8rt5Bcxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=myCzdsKc;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54C2606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 14:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D54C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=myCzdsKc
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so32319335e9.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 06:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209938; x=1798814738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jUhQXg0Z6JHgvZKIjb6YX1b6PXgPbg6PXMeb3Lw8xNk=;
        b=myCzdsKcU4mAw98pefSWh9WR0Cx9bty8l7TKbabqg5Jvex/+mDsdIMLNt13aURNFD6
         cmsD70coyclMQtrfgln7p6vOeeReFajJcuJmaXEupjHq4IfOTg+5J/wBi+it71ibxlOu
         mksqNw8HlBtS5LkiMsKX36aCqk0uC7K40dry+xsJ4oAXMNyyI/Y7GWtNouOc9ZET9HAu
         Z0B2FHy3eko3sM93ONQFI+3I9HmqUQwU7Ru76Tj4cRdJJ4Q/3UmfDHt4jJ+ZA5b1hoCv
         itAmtHrTuhrfUaAOCw+iGc2tJ9Qsik6EUv0LlorTHa7arlF9sQFOCNWnPOZCE6Ajyn54
         Jfxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209938; x=1798814738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jUhQXg0Z6JHgvZKIjb6YX1b6PXgPbg6PXMeb3Lw8xNk=;
        b=u+l6B7BI4NuqFSBW3Ad+JDE60/OVMBrHXxtnY+P/DmkL7wtm3HBQj0I+WpTX2fuEgY
         cfHMuzZZdPgnSBy7TbdbzRfXBkoOByqV/vPmUiASrUxcsbIGZ+err1dc3oIFTnsEuiFK
         ViRZYVLvoJIFjhEhtxUmMdDsw2sNgXwB1EK9DeIxeMkg+yoEdzAjrfdEarij4D+p44zS
         33H1TfUoF2kcJhxOg4tIM1vRYH8dcYjjifUKuo1ZN8mdQWHS8FO+2yMIRK5a/xxEPpkU
         W/XBVSEq4xWFoyPyi8w1zpUBWAVle6Fh9yTIQh6/mBfjUdhNA/VEyFJnnifEn0nq0AdG
         tbJg==
X-Gm-Message-State: AB4q+uG6M1tNeVLSdmFYuVvTzJiWZn9v8EbD6WvTHUTznn5gz4S0+aST
	VllsUpg45nETu/aCAaO9qcaLgGa/WXEqjF7kSXnEc2IbATt+3JSjuAvN1hQjYThjeHSDEw+xjCE
	4URltNFCd34I=
X-Gm-Gg: AZFdTZcJLRXE+w2XJvah4hqUWUtpDeV9Pzz0dbJh21hBePzL1AQGKGPz6G1EMW+CV0h
	HFhVw8qcDmJObIt+x3PMc2RAkirLcoXVrjAsJb13kkFy3eKcGUvSTIAsshPt/8psBio55bargBF
	FE4QHCY/9yLcBbYMW7ghMsl2k4h6Bj8gXiKksGODF1fJ4rKNSZuWRb7+3tfPRcsBUmhX8LKdWyT
	Mdedy0aAp5xzSuRYuh94hWLmqPzLxOkZ3TC9hkDrVaPAi8ELxRjz5jf8VBsyCBC/t/sgVmnOMJS
	cvGr+G1ywhXf1Qq2yy5M7Dfgq5G7A9EKkdSTOVyOGeRiZzpihY2GKO3Jw5eyUttdGlPXyi3Eisa
	72VjvvoONByfp160JGoeo0bcG4hjjIFLhOBkBmCE9bSSgUrTyqaM/d8mAnVSPDgyyqGJ5CwoMai
	03VhWUf5merhJoNE8h+kbsFrhmf75UotmDMEd/i1SNin+2tf6hqJPiThXByrsZrf1TH/z/r9TAV
	+Fc3zaU/rhucvs3BSM7IzvRXu+R8WCV8DI0YnL7boYNbq2BJMwGDphpbgvYXa49FTDZwTFwPcOT
	H5LtSSCZEKGmPMHWST9FL5h51rp9Uv6PZXOTsx39tuYlSsNClbE4ZhCQD1675jHxPg/fWtoCLAE
	wv+aIQtQaikiyq/uPWEWrdFLhll0RiI9ou2NrWCxna7uybTgrBxwYnAJN0BrF0mid4gtOfLe7tP
	5kt+vYs+InwauuT4VgrD2ll1zMbTYZ0QjGPGfLaJ+eCH0t3hbfn9GiKqmZ2A==
X-Received: by 2002:a05:600c:a46:b0:4bd:8d60:42e7 with SMTP id 5b1f17b1804b1-4bdcf895fa8mr196707965e9.10.1798209938254;
        Fri, 25 Dec 2026 06:45:38 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm225296445e9.10.2026.12.25.06.45.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:45:37 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 03/15] bpf: Compare packet pointers with a 64-bit jump
Date: Fri, 25 Dec 2026 15:45:36 +0100
Message-ID: <20261225144536.26517-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288281@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-4-sebastian@sebastiandrazsky.com> <sashiko-outbox-288281@kernel.org>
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

On Fri, 25 Dec 2026, sashiko-bot@kernel.org wrote:
> Can an imprecise early pass poison aux->number_jmp32 for all later passes?

Yes. v2 clears number_jmp32 at the start of each new pass. The new
selftest jmp32_slot needs that: the first pass loads a number from one of
two stack slots, the next pass loads the packet pointer.

> Should widen_pkt_jmp32() avoid mutating insn->code and aux flags when
> env->path_sensitive is set?

Yes. A program loaded with a loop of 4000 trips and was refused with 4001,
because the path-sensitive run came to the jump on a path that no real run
takes. In v2 that run does not change the jump.

> Is sub->proven too coarse here to tell whether an earlier main program relied
> on this jump being widened?

Yes. v2 has a flag for each jump instead, which says that an earlier main
program came to this jump. The selftest pkt_jmp32 has two more programs
that share a function, and the first of them does not get to the jump.
They can be loaded together again.

> Can a later main program silently revert a 64-bit jump that an earlier main
> program relied on along a speculative path?

It can. In a test the final code had the 32-bit jump, and the first main
program was checked with the 64-bit one, on a speculative path only. I
have not seen an access out of bounds from it, but a proven main program
must keep its jump. In v2 a speculative state does not change the jump, and
the new flag is also set for a jump that only a speculative path came to.

> Are widen_pkt_jmp32() mutations rolled back when a speculative path fails in
> do_check_insn() and is dropped by nospec_ends_path()?

They were not, and a correct program was refused without CAP_PERFMON
because of it. With v2 a speculative state changes nothing, so there is
nothing to roll back. The new selftest is no_perfmon_jmp32.
