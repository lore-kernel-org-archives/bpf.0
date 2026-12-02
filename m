Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221242;
	b=5fgSRqczFfTnw0smnnvA2Y1E23kwMxqBQABRr3sTztMrDlDY25xSwzOzP+M1iN9o3gkg
	 ObdoRvoWfvgbAa2LfqozWwsWIWyZ+hm+mNd391Ot2DhIsInybiOJruvZA7LYiKCIUR9Ui
	 PBvWgYq/WIx6F9xHradwfqENaJhQYSvga/DVqevMuRL7lBi8DojhjmTgn86TiqG9epmfM
	 3uA1QT8j0ZSzFC/aRFBF6+o+PgEeiU8frRBfioB1iU5g6C89Hm5gm+AcV2u1OSNYqM+hZ
	 VHP09aobp5nmmQeHX49zavIJGDytj5hnS0hAcmkuib2uh8JYsuazJJSCxDHQNoacSVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221242;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K8gWjOHAJgKmos0r3nUQYaw7/zsEMthr5GdvdDiGaEg=;
	b=FGeKdXPvjZrdFPrNiPsLAZuN8zSfvQNg7bAq419M3Fda9DuWDUmOvBAAMAgv2piAqEnA
	 LIErJG/ftq9DmFJ2X0f26d4R6iiMEN1OdR0txyXlWb9X4/M5KIGYdL9XkX+4Ya6ADZeF4
	 hQO/HwFAPDLK/QksZFma0B7v5jQ0RN3aJ8RsqDG4nCep7TPNuVb1uFvnqQTXeWmJn1DoS
	 dNl9StfX/wyAvC3EcelCDN/clYiFjZwbC4o+PLwBKCK2mRf/GJpF1fnPpxBjZKB/TIp5a
	 o2EohsYh5a8Vfl22pM9LkgOGOF2qkDRjAzo7vcff86a2A98uNnBVvBhvPuzg2Fdf5qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L749KHoS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E852606A31A;
	Wed,  2 Dec 2026 14:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L749KHoS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EA821F0089F;
	Wed,  2 Dec 2026 14:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221242;
	bh=K8gWjOHAJgKmos0r3nUQYaw7/zsEMthr5GdvdDiGaEg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L749KHoSNefoHp3zNzAIRUxUkKQIHDYMfWz+BQREqNkyUuAIvLM+VAJX0zzpXAaOF
	 pK8YoP+jHBmwcQeaXPAeI0sFSHefEYjgToS8BrHHPMJEoSwpX38CgPCBmsTaEJ4J0k
	 qfW7XOrI7jV4mB5hlLnGNJ/K+P9A7txFD+HD6hX+34hSRi4FDRpgKXKSp+aTcOUHwA
	 j6GT6T/7o5plAZ/6Vp0htBLKbHPsygrsn9wNwvdZw2/roMM6+oEABk+eRALlo/seFH
	 sK0jCYDR3onXcAUEFl84g9FKCDhTki3KR0M2q0XpPQSWpIO/2CZTh770ppngji2wmM
	 s4JuVcyM9TUnw==
Date: Wed, 2 Dec 2026 14:20:20 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Eric Curtin <eric.curtin@docker.com>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, Russell King <linux@armlinux.org.uk>, 
	Samuel Holland <samuel.holland@sifive.com>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Gary Yang <gary.yang@cixtech.com>, 
	Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Magnus Damm <magnus.damm@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, netdev@vger.kernel.org, 
	intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, 
	x86@kernel.org, linux-coco@lists.linux.dev, kvm@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linaro-mm-sig@lists.linaro.org
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
Message-ID: <axAo7QTXweUmrJry@gremlin>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
 <aw_jWZ_swp33wzh7@gremlin>
 <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>

Nacked-by: Lorenzo Stoakes <ljs@kernel.org>

--
Cheers, Lorenzo
