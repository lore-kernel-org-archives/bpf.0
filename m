Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845310;
	b=EKI6eP32rxatLQy65v7VAQ+MMUF6gKxp+WQNDRNzXopGSzX4obj5T82q45FFoB/mb4Oi
	 bXyC0r4Ps8yXZreTYmln1+vRWN/un/v31fGA6BVoq4WJOgdmkm5DgndBg32s3EiPTHWw+
	 zr3zz/BSvqg9OL6VBcsVN3c2dOzxziAMSYJ7clIGLebbFxdw09jqeXf2b8mV0mgCFGaHr
	 cEGUlNRIdMwmEWh63hklk2JjSyNRZQVRiL11PIGxn9cZdFh3JblajY/uzZ5GBtYiPyEp5
	 aGaeaYqSM2djHnTMHJVugG+xzyZj8/Qv/J5CGwtHN/W2Uz+/k8XbJZviSEFori0sWIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845310;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=K7KSJ3qHNl/z/mCmtfGyO2Mj92OF2tdds+tq3oIaCEA=;
	b=KvKimhLzopP0Ij2W8EQxiA5h/ky4snkrmGavJ4EdRRB3cF8GNu/RF0xNMZCMcBhYuJ6I
	 vvWt11UQtsFx5QGDu3642/QTCKznZ0VtmeyZe5HAKzNke3UrBJam2BokSGd5eRI6txj09
	 BGbpaNTU7dvs9fWkhFAny5RB3wKUFysTRRJjHbitTpZi8J3Voz11K86uYTv3ObpNW7rZY
	 UswrhmvAyPwYpuv99i1O03y53QD0Zu6RZd4X3jgKZk6Y7mKZve7kA+DWuQ6ieYGvnZSs7
	 Aj85glrNOcwLRL0accwZZpd8h+Q4/kDGOUcx6mfuOs/fZvYC0BkgagVIEIUU7cXk99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	dkim=pass header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=AeWkWN+9;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6DB606A31A;
	Mon, 21 Dec 2026 09:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A6DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=AeWkWN+9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tu-dortmund.de;
	s=unimail; t=1797845258;
	bh=K7KSJ3qHNl/z/mCmtfGyO2Mj92OF2tdds+tq3oIaCEA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AeWkWN+9pfqdGgUdi99HwP+pWOYWLMuwJfCZz0Lw5MBYFKTiBkRYBbcMyObiAlbg4
	 Z7IjegKxSanQWA37g1KeBe+Ubmw7Z3mkLhqjLaoxVKwz2D21zGjcdULPVOQJK4V7P8
	 LZZjx+PENNPNSmt1pmWDLPOmZLBMDR7MJ9VQGJQo=
Received: from [10.43.16.23] ([10.43.16.23])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.13/8.19.0.13) with ESMTPSA id 6BL9RWHu017371
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 10:27:32 +0100 (CET)
Message-ID: <f7efc333-4216-48ab-abcd-c5af0bac66fe@tu-dortmund.de>
Date: Mon, 21 Dec 2026 10:27:31 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v10 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
To: j.koeppeler@tu-berlin.de, hawk@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        willemb@google.com, horms@kernel.org, corbet@lwn.net,
        skhan@linuxfoundation.org, rdunlap@infradead.org,
        akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
        john.fastabend@gmail.com, sdf@fomichev.me,
        wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
        david.laight.linux@gmail.com, linux-kernel@vger.kernel.org,
        linux-doc@vger.kernel.org, bpf@vger.kernel.org, carges@cloudflare.com,
        mfreemon@cloudflare.com, toke@toke.dk, leitao@debian.org,
        kernel-team@cloudflare.com, netdev-bot+sashiko@kernel.org
References: <20261214164113.34508-5-simon.schippers@tu-dortmund.de>
 <179761815663.3147.15445759560157447104@kernel.org>
Content-Language: en-US
From: Simon Schippers <simon.schippers@tu-dortmund.de>
In-Reply-To: <179761815663.3147.15445759560157447104@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 19:22, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Does putting packet counts under byte_queue_limits risk making a
> mixed-unit ABI permanent?

...

> Once merged, packet counts under byte_queue_limits become ABI for
> veth. Has this been agreed with the netdev maintainers? Could veth
> account skb->len instead and let the limit adapt? If packet units are
> really needed, could the unit be exposed somewhere userspace can read
> it, with the inflight, limit_max and limit_min entries updated too?

Jesper, Jonas: I am considering moving veth's BQL files to a new
sysfs packet_queue_limits directory, documented in packets and selected
by a net_device bit. It only needs a few lines of code changes and a
bit of documentation. Are you fine with that?

Happy holidays!
Simon
