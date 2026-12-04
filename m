Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410152;
	b=fzRlrXOMYCVwtQUYhKDwM9N8Dm7iPWj7fYNC7K7VVTQnG8ek1rs3R6ZlC7mz8OokvirC
	 t/KEgY+cMEDcl3QKV6iNqZgFnuKxkKw96So3Pdx1anqT2eojjUneAK0BAxgUqVTIMrqki
	 yAG0X6sRTb9U+0HA+cFjMudmFZk+VwpDtwgDZZpnVffALlNo/maVXd9s89m3Twmj0bx6b
	 7EuhiIM2yZvnrvhcxkQ0E+EMq4v+db8ICw/3ITVl0mJS3W6D9rqnOy3q/VH3lpsvpaT2K
	 U33Ds5ge8zKsWq0Se3zkq/j85oMySIg0/1Vhj+J2P/AJ9S30Cj+VHpAZ0TjcMk56sWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HHWuxUys639vCqmkoZvTNoRCWrtSeax5DMTkVx+kyZQ=;
	b=R0vB6Q9pnOdZI7BC2j4EOr4mUH3crjfkVaL+ON5FFDHrpFFfU0JEZQSQeSzj55K4zACd
	 kQANdjtflPORlazy2ChswBupBxPKEEb/3nW484D2E1JrLz3xcXnOxeSaVeROCKri9zKeR
	 w49/5PrhiVthkyJw6c31ZUcqQBAd2PpqdzY9uqZr5JzVULTzJyhNQ+7CjxsvO6ucN8AhH
	 Rc32dkWoldBQFZ8ELYqpwSMMNZX1FQYw2IW/pcO9qQc5FIkmkMhNLOirehXcf+X6+OFrS
	 XQgP95M2r2Qb6lHo+V2zriJ8bMxic6fXyppyCHOjn7kouHYTduvzdceveFRCN02Tpwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ICmWZ3t7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDEE606A69A
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 18:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDEE606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ICmWZ3t7
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so887a12.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:49:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410149; cv=none;
        d=google.com; s=arc-20260327;
        b=Am/fR+u3NlXgFx6GuN+pE30IYdcl/2AQmWmUCoXvjRgRhw67AVC+gNASpr5i16B+SW
         +M1FMyPreiF269yR9h8qiJFYEln0gj+SUBYO2B5dTtRSvxspeC23KFdQmrf322RxQWh8
         VTX5FXtoyncmdVMZyr/TGw9QTTiGtGhNcbhtpMwk5Y0XFwVVNQR70+rPVIXnOMPVH9ge
         ExMFJbUsLOjrMizHw7rVPxHwWJznZGoWyMiNhrVIWnrqnjk/B9PCB3HhcgOeu5E04Y1d
         XTLpIf2xi+QaMP8pamWalApb3kVY+KPbfF+hC4qAnOqzU8adb4g9/rrqr0hBjv/Z3Pvg
         QSFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HHWuxUys639vCqmkoZvTNoRCWrtSeax5DMTkVx+kyZQ=;
        fh=+pVxmsQSaaEfNsHUrVClc1t2CV36VHSJeQKMVksEKj4=;
        b=FJyXW4zvmNW2OEAIbGbVQ/jt2syNnHfMYmH6DtjxX0FPUId5OA+FHXkr3z1Ni/mCcp
         Pivdg9B/7Lv29KGKPDtA+x/rPCUvvJcc/Q1dOSrOsRoBmwS/0TPmgx7fgpXRDy9p/zMw
         VR7qLD5ALE6Ghc6oVruEmVXfryOX+p5YjVlbfov29oFWlKvvYwS5RO637bm2Ve2yZQJH
         4Ekm3fMWXts8CMJanw8z0xGDoy4JG236jwDhwGJWGdZgqq7hLC0n7dt8oxaiJ/GLboCu
         g0BEURdG7lAqzL8SZMj4DUBsrP2jyVEHRCGQXjQ9IF0TVXAxigd6sMfrhmi7WJGnHNF6
         6Rnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796410149; x=1797014949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HHWuxUys639vCqmkoZvTNoRCWrtSeax5DMTkVx+kyZQ=;
        b=ICmWZ3t7jLibf6OZE5lt3Cti1uyJsvd7GRJ1yRLt2t1+URB5BuO8T4+bkAG4RaCmWI
         ehQ27utAwioAo4Jy7X00goeKkWFMJvsM9MQQdtyYhgR6ToCt5JdCp573OiineN8XOgF3
         jfSrkJMpgb/TwKAOz4RUy2E2fs1TRAGQ/y6BtdQP83l8awycCPDVZz9Ee2hT0VN+P4l2
         buiv7H/yep7KP9yCwytW3A1wrfSxoLwLpiBGhBjhp4CAnM3Qo2y3XBvqyEtvh6bHDrc2
         K393vYgE48ZHHEjRoraiE/hf9B/MzCW6T4TYB4KUAEPDYn4Gh8Qa6kW9scF02Zax6Zvq
         6C6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410149; x=1797014949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHWuxUys639vCqmkoZvTNoRCWrtSeax5DMTkVx+kyZQ=;
        b=DfjWgXW6S00TBYdmLH7YxFpLXiunZ8U/xInr+tLPy0qkvPpRhvXo/vrddghnPNegNQ
         pX6KyD9ZCjRzNiCP/J3qVzGTYduOY1wXDHG9hMkqJvMJdcivB9vikIPbYqWBWrD929l/
         7Dq0nPLpRUgO5KS10Vz4EUZ1B3MxzjGBWHWApHnFv6Q+GXP8/WiXw+Q+C5lMRl8ZFu/J
         w8hJcOP95GfR0pDTCHNzAxfGbRRfZA0vW3bDWwvK5AaFzl7BvJgVavQIpC8A/U/O2C/i
         oL7xQamvgelco8C2SQj7oJCoxdvZG5GvgEV+xTHWvelkU0lDF2/1qYGGKE85eiBqbTA0
         lGyQ==
X-Forwarded-Encrypted: i=1; AL+hErERT+/IowLtoh5yBelBCE4QzR63STnGj3+F0Dil9aEiiStn8yEa7Z7Ays/JlrLjoNlCXAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHZyAgsdTx/OrIB4ZPG8LAyhg4CCi/ZyE5tMeigM+dy13PQKbg
	Lng3dIp23uOavgxqY2KE9VF0PMVoUfAhc3tgn+c7kgUM/eGnP1K5K/JsFDyk7mthYell+iiFK+B
	ss5ei1XSv8IBBq/2jmMqOBgwNR3SeLCezASd29h9z
X-Gm-Gg: AZFdTZcngOwbO+n+7uNn2VltiUk4KXLjiYLU6vcuQj7kaE6gVtM/ZWVPB8BhOTjpHVZ
	pP4rfkBReYTonG+DvtyIllUmk4H+pOY6kFdaMapwfUPSR2tCPaaVZcgr/t0vcaPDAU/4/BpkONl
	/NDgyZ1YvoypwiAord33mnaCArr6j/J86NLkZtWh6VK/IoKlfeq1iYM0UAyghWTlyp8dMb0u+lF
	Zd07u3TwbGg5ritrlAB7M2c1x3JxPPTDZZStJ1HFOlVAWKgmyvzwjGhezyQsEFkj/32aAmRlOJk
	PtwjY9IeTHSpS64fxD6xzNK3JxAq6x2rEdYpNQFwJcvAwHY4HavzHlNOgHBvWf/rHT6rxGjzLEa
	rvSOmreCLyUM3BVEIKx22P/AhrM+eEpU5BFzBw+rjLmkUzL5U6cdDmZN6UOQeeJ56+lWauKlU0+
	KowD6/lPHmuogmq2eEH6CPyQ4LEazTs6YAe23UpR2GwRrK1IY=
X-Received: by 2002:a05:6402:e8d:b0:6bb:c9ea:bb82 with SMTP id
 4fb4d7f45d1cf-6bcd91beea4mr2533a12.2.1796410149157; Fri, 04 Dec 2026 10:49:09
 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <62d1a0251d6eef295df7215f274cce53dec2d6e9.1796329894.git.tavip@google.com>
In-Reply-To: <62d1a0251d6eef295df7215f274cce53dec2d6e9.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:48:57 -0800
X-Gm-Features: Aa3M54rmc56HWwjnoHA2V5la-LXkaKjmvD6qOfB5UabLHMZPY8ZQxCZHfpPAaAc
Message-ID: <CAHS8izMK78wmAiYvsLL4XAamu_UwnyCE=y5+YYDBgHEKSzS6dg@mail.gmail.com>
Subject: Re: [PATCH net 09/10] selftests: drv-net: devmem: test unreadable
 kTLS RX
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Add an end-to-end devmem.py protocol regression test covering unreadable
> net_iov skbs on kTLS TLS_RX decryption, verifying that configuring
> TLS_RX on a socket with queued unreadable devmem fragments rejects the
> record cleanly with EFAULT.
>
> Bind the devmem RX queue directly from Python rather than via ncdevmem
> so the test owns the TCP socket and can install TLS_RX while unreadable
> devmem fragments are already queued.
>
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>

I would drop this. ktLS + unreadable is not an interesting use case
worthy of a test case in the tree. It's just an LLM-ism to add a test
for everything it does I think.

--=20
Thanks,
Mina
