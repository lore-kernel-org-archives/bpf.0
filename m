Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227851;
	b=kkLU7duJGgQx50MqWGdH0pPSOeMX+9MmW5mm3ObDT92tfEyP4qgrvpUyUQ+jyv6gPKgi
	 VEiLG2jm0folDqM/7hV7FYQWph4ChufQP93PPaqy+N/MD2A5pUc+eYLler7OIywNnhpZj
	 Xs3VbKOOooKGne+Ia/AZiN+asL8+muzN3M5NJ+pZ2ftXFirvL7tOTmnVrhawCFHf7drxd
	 oslIlg0xzAANd3KHCmyCcUX1olqvjtKNsZe5anSldvEbHiLxIh5j1b8qQ9fmiCKeX7wMl
	 2yNTanTk2hGrAbBRRIeysLw0o3duu3ww0YfJm+IK9O0Hd/+QNwt+BDQq+BstPyo8iFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227851;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XjFqmdsz+HK4+1oRHoxq0NB4nl6PK/m5tl6ZdWIwDUU=;
	b=LxGztIU+ZXCllDAjJLbiR45oVh4SXAe16hW4vCjhHMlvmVLprP24iZqMNZa06NsLQa5/
	 SV+jpTWG9wy4s9OfWALBWXEZYcEdBj4Wr98AkZf2NW3NnsSb3fsRKDzcknCL5zjwdsMzt
	 CccR7tIm43DdDo6boX7ZeXYaJS2wZUgC68VevB5amDDY4HIwvJ4F5ukVUS2NOvnGwuBrK
	 FjDcMBjFEm7qLVuwsKlEJtxa5F8VrE1E44jxB/obWX8b16g+RL/2L8DTCuS6OoGD/z3K1
	 bf5jxd02wNnGMOlHloCJmCgMa2vDKha/BdOeD0NbzNv3noanZonIwnB6G1qsXah51fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B711606A31D;
	Mon, 14 Dec 2026 05:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B711606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Received: from [129.217.186.72] ([129.217.186.72])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.13/8.19.0.13) with ESMTPSA id 6BE5ul9E014188
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 06:56:47 +0100 (CET)
Message-ID: <c4e8900e-0555-4d9b-a6e6-22bfe0574de3@tu-dortmund.de>
Date: Mon, 14 Dec 2026 06:56:46 +0100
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
Subject: Re: [PATCH net-next v9 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
To: David Laight <david.laight.linux@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        willemb@google.com, horms@kernel.org, corbet@lwn.net,
        skhan@linuxfoundation.org, rdunlap@infradead.org,
        akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
        hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
        j.koeppeler@tu-berlin.de,
        wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        bpf@vger.kernel.org
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
 <20261213103051.48342-5-simon.schippers@tu-dortmund.de>
 <20261213113716.51f50737@pumpkin>
Content-Language: en-US
From: Simon Schippers <simon.schippers@tu-dortmund.de>
In-Reply-To: <20261213113716.51f50737@pumpkin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/13/26 12:37, David Laight wrote:
> On Sun, 13 Dec 2026 11:30:51 +0100
> Simon Schippers <simon.schippers@tu-dortmund.de> wrote:
> 
>> +				netdev_tx_completed_queue_batched(peer_txq,
>> +								  1, 1);
> 
> With the current rules there is no need for that line break.
> 
> David

Hi,
I agree, it is a bit ugly, but the patchwork checkpatch run on v8
warned about it:

WARNING: line length of 82 exceeds 80 columns
#251: FILE: drivers/net/veth.c:1024:
+				netdev_tx_completed_queue_batched(peer_txq, 1, 1);

total: 0 errors, 1 warnings, 0 checks, 211 lines checked

https://netdev-ctrl.bots.linux.dev/logview.html?f=/logs/build/1236171/15068454/checkpatch/stdout
