Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656313;
	b=ZMjO7SVjC+aJqp2sYxMRT9yH7mbPJIbUf286DSFhQluua2NkPL1tTTjaoHQlD+CEdqDI
	 kJf/kTaJWFl6z7ShdtDl7bhC2AyzkbTyj6hN/IWhGTy4EskpypghNanw8OMjp49LqpGOv
	 +g3RYPSRGq7DyNDNqDvYggt2M8smBRQ18Y/AoqRd/rtb8K2Kx+tUR43R1rcXQecoxMP7l
	 agH4OdZf57geLecJyaHfalZGTRIdgEKjGL5VssU6QuoMR7lDWLUP+zr33Q+tz5cgJ/i87
	 tFWuI0pilUA8rn/InSV/zfKMI46neq11CaIt5l0IEeseP+1OA/CFiF1veZ0QL9gDKiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=sBSie+MJJWXC1EtOV0M0xl4M/vC+78bC+m8x5dl60Iw=;
	b=Khl4PwMVuBD4MmyVt678IZAS8f0XNdDM1P6wxJ/wmghQYNqT1VfdF+CPIQUwbt77mIbO
	 M79wNe2wIH70qQcbsclijywnpKiYIlEV2LjEuS7jZCFk2mmRfsiPELdFG+VczowF+zpH9
	 7rMYgACbLoPncZyaLUmXEW2M69dOnTRVkdX5+SszPZ4twQU8mpTssQTgo2F4UfzibCqFu
	 E7vl2pk4LLlJ8JRn0f9LpXbWk0GXqI9/l8z231iua/SwZClAh+vnE49Jl3N+zPVGAQgj2
	 K40JSSieGzVToc8+2Epd/mt6wwbfdVIdVuxCTwoOeiN9e/M3gt5cm46/L3M2ntBNMzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Abi6QUts;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C318606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 04:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C318606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Abi6QUts
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f04b691931so849263e0c.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797656312; x=1798261112; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sBSie+MJJWXC1EtOV0M0xl4M/vC+78bC+m8x5dl60Iw=;
        b=Abi6QUtsKxDPqXz5ne8QVeNGswMaJJxYslmV7cnpiv9Piz8jzjfQUkvpq+zjHJX0OC
         E6dsWtj75/ajQ7gRngruTU8FH3SXtkE4jgq4HHao99HYb8nagPFZC1Si4ZcOavu3IloX
         o8YlcC2k8l5zwsgpELmoJpX+KakUqlke57KY/vDuxwpe8aw5p4jMaB/DRj4eiWRbiZsp
         KiZn8mSNSKrRvAS2SsxVkamQ1Ctzx069SjjXD7RSMVS+l7y1Eltf7fYIQPik9Pz59gVK
         JGC/TSTY7AvlSXVcB2PjUmd53O7YVr5MuruZ3TKVa1gDfyGc3vl8+3Hk+DvgMYNBKMxn
         85WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797656312; x=1798261112;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sBSie+MJJWXC1EtOV0M0xl4M/vC+78bC+m8x5dl60Iw=;
        b=fs2inDpOcEKtHI3+TiURXQRqxbirkglHFabXkzZgcn4w//uTFZCaGaUm0g+sDzoWU3
         b/1QDaLwEIXy0pN5h+IihuG6+2lXgKdgaNaQ95CbWtTnqM7yf8j2RzmmUM3Lz3INpIFz
         XZGHPfcOdGBg5nrKDHXoKjv/ttsEkMhy1XA3YWmK93QFrPM2TwAHIhcUlMxjUHHx5j6z
         V5t35FKsL4L0VI3BoN8EZ2Fipizkne7v3qcPi26c/WfvXJpiIUMRVzjvcthuIRJcWpW/
         tEt6W36RAjU93EhcYqrpgOzrmqeL3WlmIQ1DYX6KJvI/45ZC+mydjTjMcerTF55zl+zN
         DDFg==
X-Forwarded-Encrypted: i=1; AL+hErEoAmcyvMCOPDhw75aTGBY8ALq8idftZJMcKyUkAUHCy4PfsZkTRg2/s31anhEsUhfsO/M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyb5obMBMMAlD5n3Qf/qzcwxo07r4S2nrz2Eoi0v22e2uCShzr
	Tvdzt2c7+Obi7b48Q3CyfbBDzSSP4pa7TOiRzoNqJ6JmsCtPym9VPlOz
X-Gm-Gg: AZFdTZfds0lYddJoCxjwJ6NV0zOgK3gi0jBUORwP/XmJhY5eCn5g/cqEVA/EDYpGq7Y
	hT9SxPNuNjMXtcBDQ+maqmqStfqo8n8G8S7j7gHAQGGxA+okyA+9EpNlTt5wom7tmjv0ZZIxj7G
	Zm6pycmLO3aeg8H3EBwqw7vysYleImDu/BGj7lIWLx/yfLW6D/H0w4pjQWl8CJ/sAaDgmCVoMVd
	Of4wp77Fx64Yzmc50YabpUmS50Fa0zRFFWr5o4v8MUo5h5YjAiP2IZ+FCgHiIUUlCPuOhdGs18x
	iReUBnQBIPERSYRJViGB4EMI6uwNrO80L4vnv3uwqTiWOsWX7HAsG3T52vrWcCW8g1e5cwLd9we
	oiJOPGiACwYYg0ACj1Gp8OwThFlcfb9ZDJ7hLEdsjq2EePngqvLn9Zjg9TNGlPRUu2Uu/DmSDx2
	QmQDCEymZFaUJWW9p5axJUMyxDbFIGZijN3fhfjTXY8SKW5pqNd0e5xMLVB3WeS6mcmhujkYgwl
	jtG78+riKUxg+EXmO/KFnoAd9k9pU6bsdYlfHpRwcZv9lODKvs7wEkSmxreVcki53BNdSibjNZG
	/4hrVT7cUsI1CjvhIvxWk3GUAdTgA+tybNC9BKwcQpUawSU6u2ssNjNpVrZKQj+szhfF0aNcGUl
	bi/YHylpMvC8Ft4rafTpITp0DIOYHA9Q29pUG8rX/+aU++FdZSbrchV4=
X-Received: by 2002:a05:6122:614a:b0:5f0:3994:6311 with SMTP id 71dfb90a1353d-5f1d9f2b5c0mr109414e0c.18.1797656312281;
        Fri, 18 Dec 2026 20:58:32 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm170737e0c.1.2026.12.18.20.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:58:31 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 20:58:29 -0800
Message-Id: <DNOFZ7O5WTF0.3ST3Y93CQHXBP@gmail.com>
Cc: <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <horms@kernel.org>, <willemb@google.com>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>, <shuah@kernel.org>,
 <posk@google.com>, <dsahern@gmail.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 0/3] bpf: lwt: fix IPIP and forwarded tunnel
 GSO in bpf_lwt_push_encap()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Julius Bairaktaris" <julius@bairaktaris.de>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261218184532.1340667-1-julius@bairaktaris.de>
In-Reply-To: <20261218184532.1340667-1-julius@bairaktaris.de>

On Fri Dec 18, 2026 at 10:45 AM PST, Julius Bairaktaris wrote:
> An lwt xmit program that pushes an IPv4 header over a TCP GSO packet
> loses the packet in two cases:
>
> 1/3: the outer protocol IPPROTO_IPIP is refused with -EPROTONOSUPPORT,
> since handle_gso_encap() matches IPPROTO_IP (0) instead.
>
> 2/3: on a forwarded packet that is a GSO IPIP or SIT packet already,
> bpf_lwt_push_ip_encap() moves the inner transport header off the
> innermost TCP header onto the middle IPv4 header, and
> qdisc_pkt_len_segs_init() drops the packet as SKB_DROP_REASON_SKB_BAD_GSO
> when that header's source address is below 80.0.0.0.
>
> 3/3 adds both cases to the lwt_ip_encap selftest. test_progs -t
> lwt_ip_encap under QEMU: on bpf-next/master lwt_ip_encap_ipip/egress and
> lwt_ip_encap_tunnel fail (1448 and 1428 of 5000 bytes received), with 1/3
> only the tunnel case fails, with 1/3 and 2/3 all lwt_ip_encap tests pass.
>
> Both go back to the commit that added GSO support to
> bpf_lwt_push_encap(); as neither case has ever worked, they are sent
> for bpf-next without Fixes: tags. 1/3 was found by the Sashiko review
> of another series of mine, 2/3 while testing GSO of forwarded tunnel
> packets.
>
> I used Claude (Anthropic) to help write these patches.

Unless you tell me how you're using lwt_bpf in production
and actually hit these issues... AI slop is going to be ignored.

pw-bot: cr
