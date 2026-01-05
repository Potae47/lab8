import 'package:flutter/material.dart';
import '../models/task.dart';

class ReorderableDismissibleList extends StatefulWidget {
  const ReorderableDismissibleList({super.key});

  @override
  State<ReorderableDismissibleList> createState() => _ReorderableDismissibleListState();
}

class _ReorderableDismissibleListState extends State<ReorderableDismissibleList> {
  // แก้เป็นรายการนักเตะมูลค่าสูงสุด 10 อันดับ (ตัวอย่างค่าประมาณ)
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Kylian Mbappé',
      description: 'Real Madrid • Forward • €200M',
      imageUrl: 'https://static.thairath.co.th/media/dFQROr7oWzulq5Fa6rBlGkmk9zbp4l7p0yejKnouOWeK0DXEPPCL3p2GD6szmDrhNfy.jpg',
    ),
    Task(
      id: '2',
      title: 'Erling Haaland',
      description: 'Manchester City • Forward • €180M',
      imageUrl: 'https://img.uefa.com/imgml/TP/players/1/2026/cutoff/250103758.webp',
    ),
    Task(
      id: '3',
      title: 'Jude Bellingham',
      description: 'Real Madrid • Midfielder • €170M',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTdaaRqQJumL6va6GRwhwYvr6Ojnwkxr69kpNLRDwiV0duox40pqw2IRtkFIntdNYHBuM74jk9Df7lchUOI1QL6c6IdZLMiY9n27PXK3irJgw&s=10',
    ),
    Task(
      id: '4',
      title: 'Vinícius Júnior',
      description: 'Real Madrid • Winger • €150M',
      imageUrl: 'https://img.uefa.com/imgml/TP/players/1/2026/cutoff/250121533.webp',
    ),
    Task(
      id: '5',
      title: 'Phil Foden',
      description: 'Manchester City • Midfielder • €130M',
      imageUrl: 'https://img.uefa.com/imgml/TP/players/1/2026/cutoff/250101534.webp',
    ),
    Task(
      id: '6',
      title: 'Pedri',
      description: 'FC Barcelona • Midfielder • €120M',
      imageUrl: 'https://www.footballdatabase.eu/images/photos/players/a_391/391247.jpg',
    ),
    Task(
      id: '7',
      title: 'Jamal Musiala',
      description: 'Bayern Munich • Midfielder • €110M',
      imageUrl: 'https://img.fcbayern.com/image/upload/f_auto/q_auto/t_cms-1x1-seo/v1627302821/cms/public/images/fcbayern-com/players/spielerportraits/ganzkoerper/jamal_musiala.png',
    ),
    Task(
      id: '8',
      title: 'Bukayo Saka',
      description: 'Arsenal • Winger • €105M',
      imageUrl: 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxASEhUQEA8PDxAPDw8PEBAODw8QDRAQFRUWGBURFRYZHSggGBolGxUVITIhJSkrLi4uFx8zODMsNygtLisBCgoKDg0OGxAQGy0lICYtKy0wLS8tLS0tLS0tLS0tKy0tLy0tLS0tLS0tLS0tLS0tLS0rLS0tLSstLS0tLS0tK//AABEIAKgBLAMBEQACEQEDEQH/xAAcAAEAAgMBAQEAAAAAAAAAAAAAAQIDBAUGBwj/xABBEAACAgECAwUGAwYEAwkAAAABAgADEQQhBRIxBhNBUWEHIjJxgZEUQqEjUmJyscFTgqLRFiTwFSUzQ1V0g5Lh/8QAGwEBAAMBAQEBAAAAAAAAAAAAAAECAwQFBgf/xAA5EQACAQIEAgkDAgUDBQAAAAAAAQIDEQQSITFBUQUTIjJhcYGRobHR8BTBBjNSouEjgvEVJEJTsv/aAAwDAQACEQMRAD8A+xySBAEAQBAEAQBAEAQBAEAQBAIJgFC0AobJIK95AI70QCweCCcwCYAgFTAIzAK5gEZgEZgDMAmAIBIgFoBIgEwBiAMQCIBsSCRAEAQBAEAQBAEAQBAEAQCCYBidpIMFlsA8h2r9oGj0LBLGa23PvVUcrWINt3yQF6jY7yrkkWUbnyvi/tU4k9rtp7fw9TYFdXd02FAPHmZep6/WVuy1kcU9ueKcws/G2l1UopPd7KcZ25cZ2G/WAeq4N7YtYrgaquiyolQTWjI6DIy/xb7Z29ZOZkZUfb9JqksRbEYMliq6MOhUjIP2lyhnDQQWzAIJgFTAIgCAUgFhAJgEwBAJEAsIBMAQBABEAzyCRAEAQBAEAQBAEAQBAEAQDG5gGta8kHA7UccTR6azUuOYVLsucczkgKv1JAkN2JSuz8y6m5rbGc5LO7MdySMnpnyHT6TPY03LVaRmOP8A9Mq5pFlBsl9GRtnf5RnJdMwtWR4S1yjTR7L2W9p7dJq0p9+yjV2JU1Q35bGOEsXPQjOD5j5CStCHqj9EoZoZGTMAjMAiAIAgEYgAQCYBMAQBALQCYBMAQBAM8gkQBAEAQBAEAQBAEAQBAIgGOySDRvMA8H7VuHW36B+67wmpltatMYsRSObI8cDLbeUrItE+JabT4AP72855SOmEdD1vZnRo3u8gLHb1Mze5vFKxg7TcKatiChGPSFdOzIkrq6PMuPAzRGLOp2J0AbiWkRg2Der7FgfdBcHI36qDNYu5jJWP0yk1MS8AGAVBgFoAgAwBAJgCARAEAsIBOYBaAIBEA2JBIgCAIAgCAIAgCAIAgCAIBicSQaV4gg0L0BBU9GBB+R2gk/PHEtI1KLUdmpuuocnrlGI/XE5Xu7nYtlYzcP4jdTg1ahXGzFAq8y/M8vXbpmUd+VjSO+9zPxvXXaq4VtaWDldkOxJxheozuYjffiTUt3eB5++hA2AGxk4JyGIB3yDuPqJpd21MGlfQ9r7MhV/2jVY9iViumwVd46q1lz4RUUH4jhm2HlLU9ylXY+7JNznMkAGAUzALCATAEAQCYAgEGAQDAJEAsIBOYAzAEA2ZBIgCAIAgCAIAgCAIAgCAIBR4BqXiSQaFggk+Fcd717WOqVC5vuW0IMIWUhNhjyWcU27noUoqxrayoqoz7i2YHV7bnVcAKPTYY9B5CUTbNXFI53ERUHzQbThQcsnKeby/6z6y8b8TKdr6FbmwvRfeHVVCn9JVasu9EZtFpytuiYfG+spK/SxMH7zeG5yzP0ys6DlLwBAIxAEAmAIBIgAwCIAMApmAWBgE5gE5gDMAZgG3IJEAQBAEAQBAEAQBAEAQBAKtANa4SQc+4QD5J7T+GvVZ3wP7PUOGGCcrYqjmBHh5/UzmqQ1vzOqlPRLkeTqutcisczEgDK4yB9dh85llS1OhTlLRGxxjQXqoZktXl2za9Qz5jGYTWxapTqJXf1RwNyDk7jHTfrNLWOe7Z9S9mHAaNQF1VyF30lq9x7xCK+MkkdCR7pHlNaaMarsfWEmpgXgCADAIgEwBAJgEQBAIMArAIzAJBgE80AZgE5gG7IJEAQBAEAQBAEAQBAEAQBAIMAwWiSQaF4gk8r284aL9FaDs1SNfWf461Jx9RkfWUmtDSm+0fD7GwASd+mQZz2OlOxTU3IVzzOx/jdmAPoDIincmUo23MCOMZ85exnc+y+xa/m0tyZzyagN/9q1/upmtLiY1eB9IWaGRaATAIgCAIBMACARAEAqYBWARmATAEAZgDMA6EgkQBAEAQBAEAQBAEAQBAEAgwDDZJBoagwDg9p2xpNR/7a/9UMzqd1mlLvrzPhmo0CuD4Hxx4zlU2julTUkci/hzL5fXrNVURzypNGJaG/NsBLZlwK5HxPqvsQ1HLZqKs/FVXYB/IxUn/WJNN6srVWiPr6GbGBfMAQBAEAkQBAEAiAIBUmAVMAqYAzAGYAzAGYB0pBIgCAIAgCAIAgCAIAgEQCC0Axs8kGCyyAaGquA2zuQTgbnA6nHl69BIlJLcvTpSn3UcrtTwx7tA70tzFlru5ayrc9QIZlBUkNtvsTnGN8zGo80Lo2hDq6uWfB2/L6+58eqo970M43I9BRsZb9EMdBnp4SE2S4o4ms0uCF8ZrGRjOJ6r2W8NtfWqycypQHe5hspVlKrWfmxBx/CT4TWm7s56qSVj7Dbr1Sw1YLlVVn7vlsZObpzVqS4B/e5ceom/WK9jNYWbhnXzpfyb09L38DaqvVhlSGHmDkS6dzBxcXZoyhoKk5gEwCYAgEQBAEApAIMAoYBGYAgCATAOnIJEAQBAEAQBAEAQBAIJgFGaSDC9kEGnqdaifE6rnoCfeJ8gOpPoJDklua06M6ncVzXR7rPgpKIcYs1PNX4dRUPfPhs3J85nnk+6vf7HR1FKn/Mld8o6/wB23tmOfxhdFplL6+/vMnnXTnatz4YoBJs+dhYDzAmM1COs3f8AOXH1O/DTxNZ5MLDLwzcV/u4f7Ur+JpcC9o+ltsNVlf4VM4psdlKEeT4GE/UevnWGKi3Z6HRiugK9OGeDzviuPpz+pm4/2DqvPe6Z1pZzzlcZpYnxXHw59MiXnQUtUeVTxLh2ZL7nlLuw2uWwr3XeL1Rq7Kyp9DzEEfUTF0ZHRHEU3xM+i9mOoe3nvsqqrGPdQmy0+fgFH3MvGhLiYyxMb3SPUa7iGg4RT3SKOf4lpQg32uf/ADLD4A4+I+WANsS86kKSsa4TAV8bK60XF8PTm/D3OXwztpw/WgV66mumwfC1oDU581tIzWfnj5zONenU0mj0K3RWLwl54eTa8N/VcfzQ9HZwRhh9PqWQhQFGo/5msr1A5yRbj/OR6TbI1rF/v/n5PM/VQl2a1NPxXZft3f7b+JPf6isZvp5h4vpS14A8ynIHHyAb1MupyXeXsZSw9Go7UZektPm7Xu0bmn1KOOZGDDzUgjy/3+00Uk9Uck4Sg8slZmwDJKloIIgCAIBBgFYBBgFTAKGAQDAJzAGYB1ZBIgCAIAgCAIAgCARAKOYBrW2SQadzO3u145mOAT8KjxY+g/qQPGVk7bGlKKbvLZfljPouHJWebey0jBtfd9+oX91emw8t8neUUUteJtUrymsq0jyX5q/xWPJ9ve2baY/htLjv8A22kBhSCNlUfv4wd+gI8Ttz4ivl7Mdz2+huhv1K66r3eC5/4PlV1jOxd2Z3bdndizsfMk9Z57berPtqdKEI5YpJeBWQXOxwbtLq9LtTcwX/AA2w9R/ynYfMYM0hUnDus4sV0dhsV/NhrzWj91+56er2o6kD3tPp2PmpsUfbJm/6ufJHjy/hfD37M5fBzuJ+0XX2jCNXpwf8FPfx/MxJH0xKSxNR+B0UP4ewdJ3leXm9PZW+bnkb7GclnZnZjks5LMx8yTuZz35nsKCjFRirIxiAkei7MdrNToyAG72jPvUOfdx4lD+Q/LbzBm1KtKHkebj+iaOLTb0lz+/M+xcK4pVqakvpYstmw5tnVh1Vh4Ef9bT04TU1dHweJw1TD1XTqLVflzW4jp+VjqKVHOrA3qMgXoBhtunOqjIPU8oUnHRazuiqnmjkltw8P8P/ACbtNgYBgchgCCOhB6GanMZRBAgCAIBBEAgiAVMAgwCpgGMmARmATmAdeQSIAgCAIAgCAIAgENAMFrSQaNzwC/DWJDN+XmCr64HvN9zj/JM73bN5xUYxXHd+u3xr6luIavuq7LiMimm23HnyKWx9cRKVotk0afW1Iw5tL3dj8/X3PY7WOSzO7MzeLOTlj9zPGbbd2fqNGmoRUI6JaIoZBqWNZBwwKnAOCCDgjI/Qj7ySItPVAQXGIFiGEENG3w/hb3B2VlVa+XmL94c5zgAIpJ6Hwkxi2cdfERpOKabb8v3aKDhxP/hW1XHOAlbMrk+ACuFLH0GYy32IddR76cfOzXum7epqtnoQQQcEEYIPkZU6VJSV0fRPZTrGVdRX1waWrHgLH51J+ygn+Wd2De6Pk/4opxzU5cbNeit9z396hUYdeWpx6lmGB9ST+s7T5RbnE7IagmnuiSTQxqJPxEozVsT689bn5ERTeljTExtO/PX31+jPQgy5zEiAIAgCARAKmAQYBUwDE0AiAIB2JBIgCAIAgCAIAgCAUcwDVuMkg0XGTjzOIJRuaSrkrCZ5iOYk4wCSSW/UmZxVlY3qzzzcvzkYuJ0d5RdX+/RdX6++hUf1iavFoth59XWhPk0/Zn58oO31b+s8Y/UaLvH1f1Pc9hOzBuDarnXvaCr06exMpZ4qz8w+BuV1BHQgnwnRQpZu1y4Hh9M9JKk1Qa7MtHJPVc0rcVo7PhpxO17QODrq9OvEaFIsrQi9D8YRchgw/frYEH0B8hNa8M8esXr+eB5/QmMeFrvCVXo32Xwu9reElt4+Z8xE4z7JAQSgYDPU9jGylig2goys3cNUtvIxUEg2e6AOXctthvWa0dmeD0srTi3bXTW7V9dNNbu+ltdD03ENBUnI7aui094iq2q0gcs7HCcr1AH8p3IPTPTGOiUUrO6fmvseLRr1J5oqnKOjvllbTjdSvz2uuR867Rco1NgUg4s5SRnlLrgORnwLAn6zjn3mfTYRvqIX4/Th8WPbeySoZ1NhGydwo8s4s/3/AFnZg1o2fOfxPUvVhDkn8nudWx2T0N9noBtWPq+D/wDGZ2Hy5p6LRLVa7KW/bs9hBI5Vb3AQvptn5sYirMmrNyik+Gh10lzEvAIgCAIBEAgwCpgFWgGNoBUwBAOxIJEAQBAEAQBAEAQDG5kg0rzAMGmGXHpkyGSjcx+kgsUAP06n6SCT4BrdN3V1tXTur7UGR4Bjgzx5xtJo/T8BU6yipc9ffU7mr7Za2xlcWLSa6zUg06LWAhwSvnj3R8vDEu603re3kYUuh8JCLi45ru/ad9fx+vE5lnF9S3NnUXkWEtYO9fldiACWGcE4A+0pmk+J2RwdCNrQjptotDTEg6QICEAz6HWNS4deU7FWVhlHU9UYeIMlNp3RjXoxqwyS91unwa8TovxWisc2nruNmG5PxDq1el5uq1r+fx9448NusnMl3fngcDwtappVatxyqzlbi+Xkr+Z56x8nJOSdyScnOZQ6W4xdj6p7LEC6a1iRym3nYjzCqAmfPAJ/zCejhVamfEdP1VUxjtwSX7/uertzgc2z3N3j/wAFSfCv9PuZ0njEsuHXzWvmPpzt/sJK3KvY20ljMyQCIBMAiAIBUwCsAgwDG0ApAIgHZkEiAIAgCAIAgCAQYBisMkGjeYIGgG7H0AkMujZJ8ZUkxvkZIyRg7DqT5fWCyPifbd1OtudPhsFVgx0Oa0yfvmeVXf8AqM/Quhuzg438frYm7sxdXULbbtLXz1C2qtr1NtqEZBQDI/UeXWQ6TSu2vc1p9J051HCMZOzs3l0T8TEnZvXEORpL8Ugd5lCCMjm2B3O2+2fCR1c+RpLpPCxcV1i121v/AMG5puyupW/T1anT2ImocY5XqDMo3ZQScK+PBsSypSzJSW5jU6WoSozlRmm4rk9OXi1fkT/wtqLbLDpaHaldTbp17x6RZWUJ92z3vdIHj0hUpNvKtL2LR6VoUoR6+aUsqlonZ35aa/U1bOzuqWtru7UqgVrFS2p7a1b4WdFJZQfMiR1crXsbx6Sw8qip31d7NppNrdJtWbLcS7L6qmlL3ryLPyqVZkBICZwerE7AenniJUpxSbMaXSuHrVZU4vbnpfn7HG1+nsqPJbXZU3LzctqMjEHocEdNjKNNPU6P1EKibpyTXhr9DRd9snp4yUjmnUSWZ7H3fsjwvudHpqG25a+/tH8bkuV+mcfSerTjlikfn2Kq9bWlPmzp1e+xsbYNuM9BUvT7nf5S5j4HluLqzXWOdUinvT3FZdmHKiq4JQKwJBTUALgE7YIOCMJ97f8APy56eHS6p9jhq7enNc4u/wAWPX0WBgGByGAYEdCDuDOo8dprRmWCCcQAYBEAiAQYBWAVMAqYBjMAQDsSCRAEAQBAEAQBAIMA17TJBoXmAZ9CPd+ZMqyyMpgkrjP0zIJPi/b/AE4TWPgkh1R8fukjBUemRn6zy8QrVD7/AKGk5YRX5sycT1rW6TRaYVCywV2sGCs1wXvXVUXB6YXpg9BKylmhGPHX6m2HoKliq1ZytG6vqrd1Nt+r58z3P4t/x+jtDOa7eFO/KCeU4rZzgefwfYTru+si/A+aVKLwdam7XVRfVL7mp2YBOn4WSdjrNWST+9+3wM+ZwZWn3afm/wBzpx7X6jF2/oj7dkwa2s/gderHkDcacOWBwiM9R5mHl0Mq1/pyv/V9jajL/vcPKOtqKt4u0tF4m8OFLp6OIVU0AVDRr3d3N3l2qyjF7Cc/CDgYAAl8mWM0lw35nK8XLEVsPUqT7Wd3jso6qy8/F3ZXgiodZoecDKcGRqMgYNuQDy+ZC80mFs8b/wBJTFZlhsRl/wDc0/L/AJscngPE6bbBpF76u41aiunV6mpTb+LZ+8tPJuF6jbJPhnJlKUk3l466vmdGOoVKcevdnG8W4xemVK0ddL/T2PnPE1bvrA4UN31nOEACBuY55R4DPSc73PWil1ay7WVr7+p9/wCEsbNPW5BVr0Vt9itZAIX0PLgH1zPWR8AzW47wgagI3Mqd0+V5qxYpUAcq4225lXoQcZwRmZ1Keex24LG/ps2l8ytvb80b3ur8DV0PZShcszWtzADBfCjlYspHiCMqM5/KD1kdTEu+kqzVklx4c9/D44nb06hQFHRQFG5Ow2G567ToWx5cneTZnEFSwgCARAIgkgwQVgFTAKGAYzAAgHZkEiAIAgCAIAgCAVaAa9skHPugG5oyrICjK4GxKkHDeIPrnMpdM1cJR0krFmEEGK1sAn0I+vhDLRV3Y+Kds9StustZSxAZV94EYKqAwAI2HMGnlV3eoz9D6IpOGEgn4mNe0usrp7hNQ6VBSgVAq7EkkcwGfE+PjK9ZNLKnob1sBhXUdaUE5c3ffy2OtqeGKmnqY6rVM4q0bcrNius6kZVK9yRhEsz06L6y8o9lavh8nBh8RLPOKpxs3PXi8m9/Vr5L8R7N1162rh9dlr95aouJZfcVrDy4AHxCrlY58TJlSSmoL8/EXw3SNSWCni5RSstNN7LX0zaehm1/Z7TVC+wfjHSrTaZ+7LILVsu5yBZ7myqFBIwDvJlTjG712XyUw/SGIqOnDsJuUlfW1o2vbXdttcSy8E0AflzrU5OHfjreWynmXKK4rHudcHHzYeUjq6d7a7XKvHYx079h3qZFo+bV9/zUx6Xs9W76atdTqqrLNONSrkK6VLY4FaphlPNumekRpJtK72uVq4+cI1JuEWlLLybsrtvR6b2OBrO0WsSxv+bstavnqS1zzsFyQXQtkoSPzDfB6yiqTvudEsDhnTT6tLZtfe26XLY4Frefj5yqNpyS3P0RwVcaesAluWta+bGM4ABP6Gewj85lubjVE4AGw3+ZggxajUV1j9pYlf8AO6rk+Qz1kNpF4wlLZNmHTalHLcnMQMHJR1Uk/ukj3unhLRdzOpFxeptiWMycwBAEAiCSDAKmAVMEFDAKGAQIB2ZBIgCAIAgCAIAgENANe0SSDQuEEnne1aFNNfdUe6vSh2S6v3bVKjI94bnp0mc4q1zoo1qkbRT05br2eh4XgntK4jX7trVapR/ipyWY9HTH6gzn6ySOzJTn3o28tPh3XtY9KvtT0rDlv091JI3KFbU++x/SW66+6Cw1NO8Z+6a+l0eL49ar3tYM4sVbd9jyuAy/6Sp+s4Kq7bPueiZZsNHkrpeKT+9zlP1A+pmZ2T1kontOMcb0ttaVd7binVUFE7o8v4aqtKwASRy4/aNjHV5vOcWreK9jxsPgq9Oq5ZVdxlfX/wAm29f7V6Grp+P1f9pPrbTb3bWahkKKrWLzKyVnBYDYEHr4SqqLrM78f8HRVwM/+nxwsLXtG93po03we78DNxrtDRdTqAjaiuy7UUsoIGLKa6lqAtYN1+Jsb7gSZ1FJPfV/tYzwnR9ajUpuSi0oyXlKUnK6VvJcNDHruP0M+tsTnB1Gnp02nDKAeQGsPzYO3u1yJVFeT5qyJpYGrCFCErdmTlLz1t56s6X/ABJpl1PeLq7GpTR10UIarQKHzQj8o3/LWz588dTNetipXvpa30PPeArToZXTWZzcm7rtaSav6tKx8+cbTlR9BNXizTvfYH5TaC1PIxdZqEWuLX1R9E4l7RNRQ34bT10Kq10utzhnZ1srVwQuQB8eM79J2znJaI+TpwpNXkm352X3+UeR432q4hdnn12oweq1sKk+yATNSb3NJSsuwkvJL6u7+Te9j9RbiDOWZuTS2nLsWOS9Y6n6zop7nFXnKS7Tb83c+41ibHKZRAJgCAIBEAqYJIMAqYIKMYBQwCBAOzIJEAQBAEAQBAEAgwDDYJJBpXiAeY7b6gV6K8n89fdD52EL/eUqO0Wa01eSPid6FceHNOK9z0LWRztZceU9eh3M0hHUynPQ9z2npCal616ItKj5CpJx1/5j/OB930I28DTvyf8A9M49e5JmR6NPWTkWTc5gtG7dyWglhoJZRpBRlcwZ3KiSUWjaNHUjw8m/Tr/eb0+Z4PSK7tNf1fC1Oh2jTB0zZ3fh9GR4gozoP0A+06pd1M+bkstWcfFmlTQWG8zvYta6PX+xwga29D1OnJHyDrn+onTSepxVlZH2dBNzmMkAgwSSIBBgCCCsAgwCpgFGgFDAIEA7MgkQBAEAQBAEAQCIBiskg0b4IPBe1K4jTVqPz6lM+oVHP9cTGs+ydGHXaPmfEj0+k44noSORrkHdnfflb+k1h3jCqlkZ6biGrNjNac5YL169MD9BOKbzSbP0PCUv0+GhDlFe/H5NbGB85Q6EssLF6+kIvDREgbwTbUqTBDKGQZvUqZJRlW8PtBST1TNe/Hvfygj55msOB5uOaUKjfJfU3OKDmejP/p+nI+Rew/3nXLSKPlJSU6s5LiydONjjbAMyZK2Oz7KG/wC8z66a8f6kP9p1UThr7M+4LOg5C0AgwSBAJgEQQQYBSAVMAoYBQwBiAf/Z',
    ),
    Task(
      id: '9',
      title: 'Harry Kane',
      description: 'Bayern Munich • Forward • €95M',
      imageUrl: 'https://img.fcbayern.com/image/upload/f_auto/q_auto/t_cms-1x1-seo/v1691827799/cms/public/images/fcbayern-com/players/spielerportraits/ganzkoerper/harry-kane.png'
    ),
    Task(
      id: '10',
      title: 'Mohamed Salah',
      description: 'Liverpool • Winger • €90M',
      imageUrl: 'https://backend.liverpoolfc.com/sites/default/files/styles/lg/public/2025-09/mohamed-salah-2025-26-body-shot-straight_1eed4e039fbd8ced5f98958fdf8b6235.webp?itok=ZRY1_Xr6',
    ),
  ];

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final task = _tasks.removeAt(oldIndex);
      _tasks.insert(newIndex, task);
    });
  }

  void _onDismissed(int index) {
    final task = _tasks[index];
    setState(() {
      _tasks.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Deleted ${task.title}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('นักเตะมูลค่าสูงสุด 10 อันดับ')),
      body: ReorderableListView.builder(
        padding: const EdgeInsets.all(16),
        buildDefaultDragHandles: false,
        itemCount: _tasks.length,
        onReorder: _onReorder,
        
        itemBuilder: (context, index) {
          final task = _tasks[index];
          
          // Key ต้องอยู่ที่ Dismissible (outermost widget)
          return Dismissible(
            key: ValueKey(task.id),
            direction: DismissDirection.endToStart,
            
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            
            onDismissed: (_) => _onDismissed(index),
            
            child: Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                // Drag handle + avatar (leading)
                leading: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ReorderableDragStartListener(
                      index: index,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.0),
                        child: Icon(Icons.drag_handle),
                      ),
                    ),
                    // Avatar for player
                    Builder(builder: (context) {
                      final imageUrl = task.imageUrl;
                      // Compute initials as fallback
                      final parts = task.title.split(' ');
                      final initials = parts.map((s) => s.isNotEmpty ? s[0] : '').take(2).join();
                      return CircleAvatar(
                        radius: 18,
                        backgroundColor: Colors.grey.shade200,
                        backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
                        child: imageUrl == null ? Text(initials) : null,
                      );
                    }),
                  ],
                ),
                title: Text(task.title),
                subtitle: Text(task.description),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _onDismissed(index),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}