Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531438;
	b=MzomAntPLAUHskxaCs946hvctX4Za5fWE17PXFSF64oyFsPZ/k3EATBh4ZbdVFRnC9mT
	 iMq0Z7YUyZr25vZ6PSPTCvTEg2SHaVXNLTCCHlMDjEShoE9hskhebJJ5oaCIHODas34CJ
	 qmiEiB3kuiENrGJXiSuDO+N81O6yv/TdN43U0DDH0Qr7AgIl+b/R+MNxXp5T1/7kV/B1N
	 PQQl1czLnDDvAuOWur4YXC3CH/XPKVmWHygFMAxPs0ZnyEMRT5KUVFXlopfDu4x8MlxmR
	 3fRQlKert0PkEMi3Y27STss3kn8ClAvfxStY5mMhyV9ZYcZKxDDdBwFI5kTDvlgfkoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=G/Xd+EoyEKaP4YuvW+ITTsFbhINf51GSV8wQUG8evXg=;
	b=mGa2CUL+aFdw4nnU8B6B6fo5352cnBMnjbJUegeJC1TmtNX68sZaTUdiRi79QYv1xgCl
	 Vr5YZKBn49mx2jYet2iz9kc6YewaW1xBLQH0wcSeQk5+WksVoiB4fkvHxRZSIYYm2cfSn
	 w3uan6XpSrD7jME/zeLBKcRVbE9Wm3NK3ciSG6VMiDAgTJeOjQ+m4IpUh8boqqfcwQA0E
	 tWhIekYPvfqkx1qtAtB5JtYqwPdiJyZVWgIAwdbt3pDFGuuAQs9xCFRYKzJ+bPFvioHbv
	 /fYdqkYdJfEEFBbJFpl2L+oTVAIEYzRJQXVhWixQ+Q+EKUfmBjEJHDcvgDy9JDLRlwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WX3su5er;
	arc=none smtp.remote-ip=74.125.230.202
Received: from mail-qk2-f10.google.com (mail-qk2-f10.google.com [74.125.230.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7A8606A332
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED7A8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WX3su5er
Received: by mail-qk2-f10.google.com with SMTP id af79cd13be357-930f59d1dc6so60873185a.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531437; x=1798136237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G/Xd+EoyEKaP4YuvW+ITTsFbhINf51GSV8wQUG8evXg=;
        b=WX3su5erewkq5HLf2EhiVXqq/pN3fkuvOq4khGyEkvdKkFgJ+d+sSx+HdTd1IhGVpK
         6dML0U9Ats8MH5aMM9ocnpv3WdrLqfaWD+H9A/rCaDqr9H9DavePM3KnN4omZ6rc792O
         cs5InGW2A3Nvd8Dq24M6cW0PHtEEsTlocElX48+rEPhjr161rcgW+PpfaRgiwN+AGE30
         Vt1k1ClvH/xEEWuqeLRQAsC0th6WuHJNRtPpOVwSSQhG76qSgeeCtZDk+X8f4t4h3B1A
         8ThX1lJGuNmZeIa1skJqrmBrkBAloGYeV9R7wqp+ERMdCMZbS8sLV/aQmkVGBzOXwp6L
         rzuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531437; x=1798136237;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G/Xd+EoyEKaP4YuvW+ITTsFbhINf51GSV8wQUG8evXg=;
        b=sWFHY++QYUIifysX+8g+VqkYjioLvjdLzanQtvWCAhIa3URfkwgVL+RcDYByRFnPdh
         K1nrbedBtPCPNvEUeNnQlyC2Po8K3Np7XnWHXJi3p3ZN94sxknlkYP9jL72r6q+c+8fC
         fPzGJifdRhY1bgOysX2FIXsYVvC2ITWDza6g3FaKXJmwr9dbLM51ir9gbhDkt7vffhzY
         a6QV83EN9+hhNh/06Woa2rMn2zkeX8u7cmn9tL/PIRq5rbnI8l5fniWhF4oxHj/qU23c
         fvNI0xBgxSKYD8G0ex73zDNDJ16hn9IDdDA//wjU6lWfzBaNO3UJVz4dqdSlSXB6hPSa
         xUwA==
X-Gm-Message-State: AB4q+uFXaY4URRi/lqxJ1WBcHr8pph4e5uwF8/dSfay/aVY+Y6X6ShVD
	ZPZYCbOCSxMWWtzzKhMzJNhE88HIg8FbT/jqiop33piAx7Irefns4eyjcLU2BQKZV50=
X-Gm-Gg: AZFdTZfRFXv4xmcN5WS7THnkKCTDE44B5XNo+wgh00dfEtS7owcrSZYAILN/5nMu+2o
	c+WsqO7svUBJkEJ8pBnXrN7xmIE76NbeQRIfquhC+AAeFxFGjErAlK6jmQSer7wIM4SVFo5LFl7
	8dfb+9F+cHpvnBLQOFUVQHsJwA7uHBvjl2JeT+mQSRl/ykiobCq1THQbGv/xAxwCw52TEszFKVn
	xJtOE974jsebLvNJbxDuooV5ck7arcNARdgjdeKuAYowTgiQaXULaTykEtiHTO1ecQl+yMbU2Lj
	yvm3w8L4xknTGmldIxF1T6nUZU9Dlm7Ul4ardi8H79gyQTeNt+4JU/yCc1bqULkJCfH/ilzhg0o
	3nCRQ/hJVp7y19KpPPpM8hGxJeeJWNIJ5A1kVD9+Q5x2BznkYE7cP3xDKeUTVgcmXOjQ5xIJa9B
	+v3zAyeb0/d4nrPV9p6XI+3mXae0me3JUPD3O9wFUK5Fdgs9gCuMbRZBtvGiiVswTvRkze1ue3S
	hIuFhjBLrWp79ijuvrUICjtp50iUm/wBtKeizrMjkFexZjGX6PPas6I8jiTcMDTyUmQTWvJx590
	YNFouU+IliOpGMLqXMNVPI6BK1w3xJVjBwrOBwJbHj6bE9lEe5QNbf6PWJpiqXP7lw8bZwaUtF4
	c+wryLZwlB/ipht6WJtIrK5s25ijqOZaUx114FARJB4UcwowL1V5vvPfjs/6AP2LbwgMXjHNcMl
	d//Pw=
X-Received: by 2002:a05:620a:a902:b0:945:dd80:75d7 with SMTP id af79cd13be357-94f120f3388mr397819085a.41.1797531436869;
        Thu, 17 Dec 2026 10:17:16 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:52::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm467034685a.4.2026.12.17.10.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:15 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 02/36] selftests/bpf: Exchange a task kptr with the atomic instruction
Date: Thu, 17 Dec 2026 19:17:14 +0100
Message-ID: <20261217181714.4065116-4-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275763@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <c0add5f483eac3e541c8e60639cd85cef77a57e7.1797527075.git.memxor@gmail.com> <sashiko-outbox-275763@kernel.org>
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

On Thu Dec 17, 2026 at 6:25 PM CET, sashiko-bot wrote:
> [...]
> Disabling hidden slots for non-call instructions in bpf_pad_note_acquire(),
> matching bpf_pad_note_release(), would close this.

Yes. This is the problem from the report on patch 1, see my reply there.
v2 does this, and adds a test that reaches one exchange instruction with
a kptr field on one path and a u64 on another.

> [...]
