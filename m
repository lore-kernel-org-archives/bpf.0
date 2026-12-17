Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547472;
	b=1ERBPZaxTEwZRn62Hc2SXbj7J/LQYq+frvgdBk5RHrOdJTLJu4RyZp18S53/eRMVN4Hk
	 czRIn3aLOPvYpfa5yeVVuBgq7j92md1qV6TqMJK1NkxPkHByM0BzggIVyptG7QceJytSS
	 6YO0MAeZ6/CEKmknlo3bHY2yDhxKnW4aSppDIaV9K/MZh+5+AnJ+QHE6jjupM8b8UkOlR
	 Y0vSpHUqhS1bde+C4tq2LePopWhuEGnT7IP+Tgx4FOwLO/ouBOfUgccYBeqPOANSnFzW3
	 S4Q7pTLQah8WBBVXYY0iKbfIUBP44n1qFdV/CYy5ateX1ZM8Jpibey2Ph5CSVOXoB5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9uZwWdnqRJHTZ/g+gEtm0VREs4o8X0rnL0i213ZccjY=;
	b=m6hTo6yff4ozQsPpjjiaFZuEjsv7eM6OJbWxuHDZ1B3oWUC4x2tZjZzu4elsWp3XXaQ1
	 qfa4jQeYw+qPfYySS5EVufm7qAuMh0hfePQG9s868/WWkT1wCeubgdWwP2mJooBhrHQbx
	 tulvV3DNM6S/vpSpgIo6kZb17yrg4GQUqR7MIuYpB9xDh27TdlVez6TtwQOveAOeQ4+Ge
	 T+khclSOG0nGADGCgKPFJI8pOj5y64Z+wES0L0V03lpAM58zNxr7/e2ht6tguAXFkMCDq
	 VrMUjOADE51S9HCachRGHQfKCzrxAHOaMOgUU/NLcy2aeLaGUz2XCc8S5BvmMBoE54w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=VoJ1B7RC;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4164606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 22:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4164606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=VoJ1B7RC
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so1626539a12.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 14:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797547470; x=1798152270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9uZwWdnqRJHTZ/g+gEtm0VREs4o8X0rnL0i213ZccjY=;
        b=VoJ1B7RCFdZtsAxxXPMu4KPC1FpWIPknab0VYGYFIz8HO2IkhhN6QbC5+g8SqsUBh1
         ZY9sHO+R5YXL+f0g1krVy4VunoxnxHfTObVZmiXkJZ31QRcmjTAX46VrGMG9k5Ir7Ivq
         hQ8Yt0yxegmsugjOj8GIjTGEjNE8J+W4ZiyTJfmaNwyJDKdrsMlxIjbiPn7FTZMY5tr/
         mdiaHxljhJQDG7SdM8TbMVYfKulnh/E0QAjbuLsQ2l/zWKuBn5TiNcViMRM51ZUnh+g9
         sjfbGN38aB8UXUm86U1sXk3ymEc7GinCyPWC/SJCwqooxPdhfmIOQrQ1JkUIu1EUdAOq
         x7GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547470; x=1798152270;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9uZwWdnqRJHTZ/g+gEtm0VREs4o8X0rnL0i213ZccjY=;
        b=WagrjKIRYQKU/yttUU3i8gF/TJPR3nrMpeIhIKfTB2T2fxbiAxGT+9AIDn2qs6jOmD
         PnBUF7sJT0LDpFIR9ewqdqjRcg3Zbb/rpuKjbTf4uZ8IqOHUWhrSqnNeGzTcECjLccUF
         xUJSFYIdyESNZN61Jowanyjk1JE13ooCJZ1EqHOyp9rrlkS8zlOfFR1Es3SuaQMvk0fd
         A7zXE8YGGBnraufB/JZPTvHNFLcq2gFw+Ueoyg+GYRYeEkHiuk5e/mQsCHIE+pzYAY60
         laS2b1VCWuYjSVuK4Qj5XXUO8J9JE3USkDREi15vS0NuqBKMse5Dd5UlEr/k2KSe65jv
         Ddlg==
X-Forwarded-Encrypted: i=1; AL+hErH4DKoZwvoxR/NPJRYQVlF+yqXb+4pLgV3yXviiSnebgwWR4W4Hh/v0zEjpOarud8mSYa4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdfxAjltVjwTZrdGfvP6zjBrp3dpbhzfyPrAJ5bY9CEIPFQmrv
	S+U+iOfxLcz+UYsmiUzYkHkUMc1uCiG7MAOL4xR8EL0H+tGhvgh0PoKvs7gjFvcJpk89k3RPi/4
	Y+y6FmXk=
X-Gm-Gg: AZFdTZefWjrNZgtHRQgM3VzjTENvZa6uirTuTLIFDOLuAKdGqCRI7TN0a7NSZXkzr69
	AjRmmH+isa5PkDRhw/I3GSYoyqIffstbsGJRzlCZDmCUwvRzZ8N/N2Nf2CinPi7hzydMjaRxW+r
	3FxXjcO/VeAVp68Y2K0xJpfAluTBvNhliRdm3sVacD+y8kgoc9VOK+nZsJqA2+7A3d2HINVJ3uy
	qwbRGDTmLFCp7ZrlSfc4cRzWEWULFM3LbOsEccwHrzwWLMPqQVktV/JfAnqO8gdCXYeMB6k4Obl
	0BKaciV31dX+bGli3rYGVK/AdzyeosEpqkEdAonUxfstaKT3ExKdD/9dVIw9/guv2mXtRbwg6sr
	QY1vRISVXtRM7jT/OuSgnR7uuBOtnXT+cb6mvpSUqB5muREcj7SZDM19AQcLckIW5/MFzSi8rrn
	XpFdO/4x8ug5zBxvp5I7OV7IBu/eLrVmI5dP2s5XeXR40B//Q8neehNfafex5n7QlfjK8xgjc7z
	wSISyPDcKVZXQLjddBICNKrT7j/Wm/JhepZraDZTzOZybfpwCaHuAAV8vkEP2yT8XRfyU/sasCc
	ZT0kPwP5qbH3qF4bbvXOHlNFHJGgmagoaaWcn0MK6g5jNvpASHQfXPh149JNvTvMy1Pa1g==
X-Received: by 2002:a05:6402:4598:b0:6ba:860b:b544 with SMTP id 4fb4d7f45d1cf-6cb345d4276mr1964282a12.15.1797547470344;
        Thu, 17 Dec 2026 14:44:30 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm3368558a12.4.2026.12.17.14.44.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 14:44:29 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Bryon Fryer <bryon@fryer.io>,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next 0/2] veth: use the peer's NAPI for TCP and forwarded skbs
Date: Thu, 17 Dec 2026 22:44:13 +0000
Message-ID: <20261217224415.51884-1-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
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

Enabling GRO on a veth device enables NAPI on its RX queues, but not
all skbs sent by the peer go through it. 47e550e0105b ("veth: refine
napi usage") [1] added a check in veth_xmit() to avoid the GRO
overhead. For skbs that GRO is unlikely to aggregate, the check skips
the NAPI and uses the backlog of the sending CPU. With GRO enabled on
veth1, the check on veth0 picks the path as follows:

                                              TSO off on    TSO on on
                                              veth0, or XDP veth0 (the
  skb                       destructor        on veth1      default)
  local TCP data            tcp_wfree         NAPI          backlog
  local TCP pure ACK        __sock_wfree      NAPI          backlog
  TCP SYN-ACK               sock_edemux       NAPI          backlog
  TCP SYN-ACK, syncookie    none              NAPI          backlog
  IPv6 TCP RST, no socket   none              NAPI          backlog
  AF_XDP in copy mode       xsk_destruct_skb  NAPI          backlog
  ARP                       none              NAPI          backlog
  forwarded skbs            none              NAPI          backlog
  local UDP and ICMP        sock_wfree        NAPI          NAPI (*)
  local SCTP                sock_wfree        NAPI          NAPI (*)
  AF_PACKET                 sock_wfree        NAPI          NAPI (*)
  IPv6 neighbour discovery  sock_wfree        NAPI          NAPI (*)
  IPv4 TCP RST, no socket   sock_wfree        NAPI          NAPI (*)
  TCP Fast Open SYN-ACK     sock_wfree        NAPI          NAPI (*)

  (*) only with UDP GRO forwarding or fraglist GRO on veth1,
      else backlog

The table above shows how complex the path choice is. It also brings
other problems:

  1. Maintenance. The path is chosen by skb->destructor, which other
     subsystems own. An unrelated change there can silently move
     traffic to the other path. The three SYN-ACK rows and the two TCP
     RST rows show that even one packet type does not take one path.

  2. Threaded NAPI. Since c6d21717a602 ("veth: link RX queues to their
     NAPI instances") [2], user space can find the NAPI thread of each
     RX queue and pin it. Skbs on the backlog are still processed on
     the sending CPU.

  3. Qdisc backpressure. Since dc82a33297fc ("veth: apply qdisc
     backpressure on full ptr_ring to reduce TX drops") [3], a full
     ptr_ring stops the TX queue, so a qdisc on veth0 can hold packets.
     Skbs on the backlog never stop the TX queue. The qdisc never queues
     them, and they are dropped once the backlog is full.

  4. Reordering. A flow can move between the two paths. For example, a
     TCP Fast Open SYN-ACK is owned by sock_wfree and can take the
     ptr_ring, while the data of the same connection takes the backlog.

Patch 1 removes the check. If the peer's RX queue has a NAPI, every
skb goes through it, as already happens when XDP is attached.
Patch 2 is a selftest that checks that TCP skbs go through the peer
NAPI, with and without threaded NAPI.

We have done extensive benchmarking. Two cases below show the effect,
one with threaded NAPI and one without. Each number is the median of
five runs. The scripts and raw results are in [4].

The first case shows the gain with threaded NAPI. One sender sends one
TCP flow to each of one, two, four or eight receivers over veth. Each
receiver has its own namespace, veth pair and core. The core runs the
receiver's server and its veth1 NAPI thread. With TSO on veth0 and
before patch 1, the receive path of every receiver runs on the sending
core. After it, the receive path runs in the NAPI threads on the
receiver cores. The table gives the throughput and the busy time of one
receiver core. The sending core is 100% busy in every run.

                Gbit/s                     receiver core
  receivers  TSO off  TSO on  TSO on    TSO off  TSO on  TSO on
             before   before  after     before   before  after
  1          10.4     21.3    22.0      97.2%    69.6%   86.2%
  2          10.1     21.2    23.7      48.4%    35.0%   45.2%
  4          9.9      20.8    25.6      24.2%    17.6%   23.4%
  8          9.8      20.7    29.2      12.1%    8.8%    11.9%

The patched throughput grows with the number of receivers, while stock
stays near 21 Gbit/s, the limit of the sending core. Turning TSO off
also puts the skbs on the NAPI threads, but halves the throughput.
Without threaded NAPI, this series with TSO on lowers the throughput by
about 4% compared to stock, because local TCP skbs now go through the
NAPI poll and GRO.

The second case shows the gain without threaded NAPI. One TCP flow
arrives over FOU (IPv4 in UDP) in MTU-sized packets. No FOU socket
exists, so GRO does not merge them. A tc program decapsulates the
packets and redirects them to veth0 of a pair with GRO on veth1. With
TSO on veth0 and before patch 1, the segments go to the backlog one by
one, without GRO. After it, GRO on veth1 merges them before the TCP
stack. The table gives the throughput, the number of segments that GRO
merges into one skb, and the busy time of the receiver core. The sending
core is 100% busy in every run.

                               TSO off  TSO on  TSO on
                               before   before  after
  Gbit/s                       7.1      4.3     7.1
  segments per skb after GRO   23.3     1.0     23.3
  receiver core                35.0%    57.1%   35.4%

Patch 1 raises the throughput from 4.3 to 7.1 Gbit/s. The sending core
no longer runs the TCP receive path once per segment, and the receiver
core drops from 57% to 35% busy.

On a stock kernel, turning TSO off on veth0 also gives this gain. But
then the throughput of the first case drops by more than 50%. With
patch 1, we are able to keep TSO on and get near-optimal performance in
both cases.

With patch 1, an encapsulated TSO skb also goes through the peer's GRO.
If the peer's namespace has a UDP tunnel socket, GRO leaves
skb->transport_header on the inner header. A bridge can then forward the
skb to a NIC with that header. Tunnel GRO already does this today. Bryon
Fryer's series [5] fixes this in udp_gro_complete(). Its review
suggested extending the fix to cover skbs that GRO does not merge.
Locally sent encapsulated TSO skbs are among them.

Link: https://lore.kernel.org/all/cover.1617965243.git.pabeni@redhat.com/ [1]
Link: https://lore.kernel.org/all/20261115193531.57679-1-tianyi@cloudflare.com/ [2]
Link: https://lore.kernel.org/all/174559294022.827981.1282809941662942189.stgit@firesoul/ [3]
Link: https://github.com/breakertt/linux-upstream/tree/veth-threaded-napi-tso-v1 [4]
Link: https://lore.kernel.org/all/20261112030708.1915665-1-bryon@fryer.io/ [5]

Tianyi Gao (2):
  veth: use the peer's NAPI for every skb
  selftests: net: veth: test that TCP skbs go through the peer's NAPI

 drivers/net/veth.c                  | 23 +-----------
 tools/testing/selftests/net/veth.sh | 54 +++++++++++++++++++++++++++++
 2 files changed, 55 insertions(+), 22 deletions(-)


base-commit: b7b7a42a794cd3db87b993dd6ae806271a039263
-- 
2.56.0

