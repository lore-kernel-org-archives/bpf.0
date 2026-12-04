Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371708;
	b=gDucVedTGsqsUujOf59kQoeau6gKSm1qHVDngEgnddDXqVhGJi11TK8a6A3Kgcy0gxPw
	 B/yyPGHgO39sSzQNFmxBW9IE/wN7nkMWxz9vheEahTpzVPvmMQPAcKj0pbBAoe1/R0ZAb
	 dj007utjTzMLI0K30tV2NQYBQjaNekQpY4Ed9t06daWvzRVVaW60cEPYi2Gw22ZNhZMOC
	 iPZel38i6BQHoIDMFwRQA9PzE3lWtNYoa8L1ypMCHUu9e7mqB55L+lI5ko9YvoWDyvIPY
	 MWMBvuerIK+anTSeBuRrg9zqSjtEtdq0GtCxQIVrAWZ/7LH8qWaoh6ZXzppoSWVKQYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371708;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=njGWlGrMHlFGONXmJjsQCt6olqPtTz0cWHSscLTN75g=;
	b=wHda4VA5QjNkaG9+ZAEsirZWDZNzqtzdMLBT2KaMit2OBjAOl+C2LcU/d/2Wf/GJs8GN
	 kTmnfKjxSADLxif/TVjmAKvtjFoJLOC4fLcIdyivmgJEwd0OczJ8t9K4fO/MPq5FrDnVM
	 UEuYrdGXLtWbx27zGuyG/JiBjzoAmdxarjLNAZK74f/VQR8EVehm4TYqNu0tIp0HG0yRC
	 QIduvF2TRSfyPV7KlY2OHqFaDbnyqzBNVBAMhEQfLLquiPURJji0NNO5B9yc3SObkQJ4A
	 9dBeLDK92YRCB1OZDCLuRG+26PWJPVMtYMGhOlS33DHUsWRWQGJvGBrreJSyzC1G+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	dkim=pass header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=sDiNX5ar;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20358606A32D;
	Fri,  4 Dec 2026 08:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20358606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=sDiNX5ar
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tu-dortmund.de;
	s=unimail; t=1796371676;
	bh=njGWlGrMHlFGONXmJjsQCt6olqPtTz0cWHSscLTN75g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=sDiNX5arBELNbo9KfWyYuOw+TD43/KCcoxW5thDrzkYIcM4TqUCCigZd6xao79tVl
	 oaJUbEDLNoZW+V/ha/DfULCI8hB/TkPdFEcpRnMRPvq/NRjc8cT0V0DDKaOHQosjeG
	 q6hxaUnzWH3HRY/rRCQ6d2czXLQJym20IldLM4RQ=
Received: from [129.217.186.248] ([129.217.186.248])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.2/8.19.0.2) with ESMTPSA id 6B487ku6010571
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 4 Dec 2026 09:07:54 +0100 (CET)
Message-ID: <1a478eba-51d3-4228-8e71-f62298ef57b4@tu-dortmund.de>
Date: Fri, 4 Dec 2026 09:07:46 +0100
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
Subject: Re: [PATCH net-next 0/3] veth: earlier txq wake and stop under
 backpressure
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        Tim Gebauer <tim.gebauer@tu-dortmund.de>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang <jasowangio@gmail.com>, Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>, bpf@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261125152311.805325-1-simon.schippers@tu-dortmund.de>
Content-Language: en-US
From: Simon Schippers <simon.schippers@tu-dortmund.de>
In-Reply-To: <20261125152311.805325-1-simon.schippers@tu-dortmund.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/25/26 16:23, Simon Schippers wrote:
> While working on the veth BQL series [1], I noticed that veth was
> sometimes faster with BQL enabled than without it. Debugging this showed
> two reasons, both in how veth handles a full ptr_ring since commit
> dc82a33297fc ("veth: apply qdisc backpressure on full ptr_ring to reduce
> TX drops"):

Hi, a small update:

I noticed that my previously used Ubuntu Realtime Kernel
(6.8.1-1015-realtime) on the Host reduced performance in a weird way.
I therefore reran the benchmarks (on 7.0.0-44-generic) and the patchset
still improves the performance consistently, sometimes even more. Here
are the new numbers, benchmarked with AI assistance, compared to the old
ones on the Realtime Kernel:

                        realtime host        generic host
                           net-next  series     net-next       series
  one sender, threaded NAPI
  pktgen, 64 byte UDP     1.08 Mpps  +24.8%    3.02 Mpps +36.4 +-0.4%
  iperf3 TCP            32.7 Gbit/s   +1.4%  31.7 Gbit/s +71.5 +-7.8%
  iperf3 UDP, 64 byte    362 Mbit/s   +1.4%   847 Mbit/s  +1.5 +-0.4%

  one sender, softirq NAPI
  pktgen, 64 byte UDP     0.53 Mpps   -1.8%    3.32 Mpps +21.0 +-0.7%
  iperf3 TCP            21.4 Gbit/s   -0.4%  26.9 Gbit/s  -4.4 +-2.0%

  two iperf3 senders, one queue
  TCP, softirq NAPI     25.8 Gbit/s  +51.9%  34.4 Gbit/s +12.4 +-4.9%
  TCP, threaded NAPI    22.5 Gbit/s  +15.0%  27.8 Gbit/s +36.7 +-2.7%
  UDP, threaded NAPI     701 Mbit/s  +15.2%  1069 Mbit/s  +3.1 +-0.3%

